import "package:flutter/material.dart";
import "package:flutter_template/shared/widgets/app_image_widget.dart";

/// Size presets for AppAvatar
enum AppAvatarSize {
  xs(24),
  sm(32),
  md(40),
  lg(56),
  xl(72),
  xxl(96);

  final double size;
  const AppAvatarSize(this.size);
}

/// A unified avatar widget that handles:
/// - Network images (with caching)
/// - Asset images
/// - Initials fallback when no image
/// - Online/offline indicator
/// - Custom status badge
class AppAvatar extends StatelessWidget {
  /// Image source URL or asset path (optional)
  /// If null or empty, will show initials fallback
  final String? imageUrl;

  /// Name used for generating initials fallback
  /// If null, will show a default person icon
  final String? name;

  /// Size preset for the avatar
  final AppAvatarSize size;

  /// Custom size (overrides size preset)
  final double? customSize;

  /// Border radius (defaults to circular)
  final BorderRadius? borderRadius;

  /// Whether the avatar should be circular
  final bool isCircular;

  /// Border color
  final Color? borderColor;

  /// Border width
  final double borderWidth;

  /// Background color for initials
  final Color? backgroundColor;

  /// Text color for initials
  final Color? foregroundColor;

  /// Show online indicator
  final bool showOnlineIndicator;

  /// Online status (true = online, false = offline)
  final bool isOnline;

  /// Custom indicator widget (overrides online indicator)
  final Widget? indicator;

  /// Indicator position
  final AlignmentGeometry indicatorAlignment;

  /// Custom placeholder widget
  final Widget? placeholder;

  /// Custom error widget
  final Widget? errorWidget;

  /// Font weight for initials
  final FontWeight initialsFontWeight;

  /// On tap callback
  final VoidCallback? onTap;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = AppAvatarSize.md,
    this.customSize,
    this.borderRadius,
    this.isCircular = true,
    this.borderColor,
    this.borderWidth = 0,
    this.backgroundColor,
    this.foregroundColor,
    this.showOnlineIndicator = false,
    this.isOnline = false,
    this.indicator,
    this.indicatorAlignment = Alignment.bottomRight,
    this.placeholder,
    this.errorWidget,
    this.initialsFontWeight = FontWeight.w600,
    this.onTap,
  });

  double get _size => customSize ?? size.size;

  double get _fontSize => _size * 0.4;

  double get _indicatorSize => (_size * 0.28).clamp(8.0, 20.0);

  BorderRadius get _borderRadius =>
      borderRadius ??
      (isCircular ? BorderRadius.circular(_size / 2) : BorderRadius.circular(_size * 0.2));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    Widget avatar = _buildAvatar(context, colors);

    // Add border if specified
    if (borderWidth > 0) {
      avatar = Container(
        decoration: BoxDecoration(
          borderRadius: _borderRadius,
          border: Border.all(color: borderColor ?? colors.outline, width: borderWidth),
        ),
        child: ClipRRect(borderRadius: _borderRadius, child: avatar),
      );
    }

    // Add indicator if needed
    if (showOnlineIndicator || indicator != null) {
      avatar = Stack(
        children: [
          avatar,
          Positioned.fill(
            child: Align(
              alignment: indicatorAlignment,
              child: indicator ?? _buildOnlineIndicator(colors),
            ),
          ),
        ],
      );
    }

    // Wrap with InkWell if onTap is provided
    if (onTap != null) {
      return InkWell(onTap: onTap, borderRadius: _borderRadius, child: avatar);
    }

    return avatar;
  }

  Widget _buildAvatar(BuildContext context, ColorScheme colors) {
    // If we have an image URL, try to load it
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return SizedBox(
        width: _size,
        height: _size,
        child: AppImage(
          imageUrl!,
          width: _size,
          height: _size,
          borderRadius: _borderRadius,
          placeholder: placeholder ?? _buildInitialsFallback(context, colors),
          errorWidget: errorWidget ?? _buildInitialsFallback(context, colors),
        ),
      );
    }

    // No image, show initials fallback
    return _buildInitialsFallback(context, colors);
  }

  Widget _buildInitialsFallback(BuildContext context, ColorScheme colors) {
    final initials = _getInitials(name);
    final bgColor = backgroundColor ?? _generateColorFromName(name, colors);
    final fgColor = foregroundColor ?? _getContrastColor(bgColor);

    return Container(
      width: _size,
      height: _size,
      decoration: BoxDecoration(color: bgColor, borderRadius: _borderRadius),
      child: Center(
        child: initials.isNotEmpty
            ? Text(
                initials,
                style: TextStyle(
                  color: fgColor,
                  fontSize: _fontSize,
                  fontWeight: initialsFontWeight,
                  height: 1,
                ),
              )
            : Icon(Icons.person_outline_rounded, size: _size * 0.5, color: fgColor),
      ),
    );
  }

  Widget _buildOnlineIndicator(ColorScheme colors) {
    return Container(
      width: _indicatorSize,
      height: _indicatorSize,
      decoration: BoxDecoration(
        color: isOnline ? Colors.green : colors.outline,
        shape: BoxShape.circle,
        border: Border.all(color: colors.surface, width: _indicatorSize * 0.15),
      ),
    );
  }

  /// Extracts initials from a name (max 2 characters)
  String _getInitials(String? name) {
    if (name == null || name.trim().isEmpty) return "";

    final parts = name.trim().split(RegExp(r"\s+"));
    if (parts.length == 1) {
      final firstPart = parts[0];
      return firstPart.substring(0, firstPart.length.clamp(1, 2)).toUpperCase();
    }

    return "${parts[0][0]}${parts[parts.length - 1][0]}".toUpperCase();
  }

  /// Generates a consistent color based on the name
  Color _generateColorFromName(String? name, ColorScheme colors) {
    if (name == null || name.isEmpty) {
      return colors.primaryContainer;
    }

    // Generate a hash from the name
    final hash = name.hashCode.abs();

    // List of pleasing avatar colors
    final avatarColors = [
      const Color(0xFF5C6BC0), // Indigo
      const Color(0xFF26A69A), // Teal
      const Color(0xFFEF5350), // Red
      const Color(0xFFAB47BC), // Purple
      const Color(0xFF42A5F5), // Blue
      const Color(0xFF66BB6A), // Green
      const Color(0xFFFF7043), // Deep Orange
      const Color(0xFF8D6E63), // Brown
      const Color(0xFF78909C), // Blue Grey
      const Color(0xFFEC407A), // Pink
    ];

    return avatarColors[hash % avatarColors.length];
  }

  /// Returns white or black based on background luminance
  Color _getContrastColor(Color backgroundColor) {
    return backgroundColor.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;
  }
}

/// Extension for convenient avatar creation from string
extension AppAvatarExtension on String {
  /// Creates an avatar with this string as the image URL
  AppAvatar toAvatar({
    String? name,
    AppAvatarSize size = AppAvatarSize.md,
    bool isCircular = true,
    bool showOnlineIndicator = false,
    bool isOnline = false,
  }) {
    return AppAvatar(
      imageUrl: this,
      name: name,
      size: size,
      isCircular: isCircular,
      showOnlineIndicator: showOnlineIndicator,
      isOnline: isOnline,
    );
  }
}
