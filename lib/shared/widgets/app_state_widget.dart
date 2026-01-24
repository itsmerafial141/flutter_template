import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/shared/widgets/app_image_widget.dart";

/// Type of state to display
enum AppStateType {
  empty,
  error,
  noConnection,
  noSearch,
  noPermission,
  maintenance,
  custom,
}

/// A unified state widget for displaying empty, error, and other states.
/// Provides consistent styling across the app with customizable content.
class AppStateWidget extends StatelessWidget {
  /// Type of state (affects default icon and message)
  final AppStateType type;

  /// Custom icon widget (overrides default)
  final Widget? icon;

  /// Icon data for default icon style
  final IconData? iconData;

  /// Image path for illustration (asset, network, or SVG)
  final String? imagePath;

  /// Title text
  final String? title;

  /// Subtitle/description text
  final String? subtitle;

  /// Primary action button text
  final String? actionText;

  /// Primary action callback
  final VoidCallback? onAction;

  /// Secondary action button text
  final String? secondaryActionText;

  /// Secondary action callback
  final VoidCallback? onSecondaryAction;

  /// Icon size
  final double iconSize;

  /// Image size (width & height)
  final double imageSize;

  /// Icon color (uses theme if null)
  final Color? iconColor;

  /// Icon background color
  final Color? iconBackgroundColor;

  /// Title style
  final TextStyle? titleStyle;

  /// Subtitle style
  final TextStyle? subtitleStyle;

  /// Content padding
  final EdgeInsetsGeometry padding;

  /// Spacing between elements
  final double spacing;

  /// Whether to center the content
  final bool centered;

  /// Whether to expand to fill available space
  final bool expanded;

  /// Custom child widget (displayed below subtitle)
  final Widget? child;

  const AppStateWidget({
    super.key,
    this.type = AppStateType.empty,
    this.icon,
    this.iconData,
    this.imagePath,
    this.title,
    this.subtitle,
    this.actionText,
    this.onAction,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.iconSize = 48,
    this.imageSize = 120,
    this.iconColor,
    this.iconBackgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.padding = const EdgeInsets.all(24),
    this.spacing = 16,
    this.centered = true,
    this.expanded = true,
    this.child,
  });

  /// Creates an empty state widget
  const AppStateWidget.empty({
    super.key,
    this.title = "Belum ada data",
    this.subtitle = "Data akan muncul di sini setelah tersedia",
    this.icon,
    this.iconData,
    this.imagePath,
    this.actionText,
    this.onAction,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.iconSize = 48,
    this.imageSize = 120,
    this.iconColor,
    this.iconBackgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.padding = const EdgeInsets.all(24),
    this.spacing = 16,
    this.centered = true,
    this.expanded = true,
    this.child,
  }) : type = AppStateType.empty;

  /// Creates an error state widget
  const AppStateWidget.error({
    super.key,
    this.title = "Terjadi kesalahan",
    this.subtitle = "Silakan coba lagi atau hubungi tim support jika masalah berlanjut",
    this.actionText = "Coba Lagi",
    this.onAction,
    this.icon,
    this.iconData,
    this.imagePath,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.iconSize = 48,
    this.imageSize = 120,
    this.iconColor,
    this.iconBackgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.padding = const EdgeInsets.all(24),
    this.spacing = 16,
    this.centered = true,
    this.expanded = true,
    this.child,
  }) : type = AppStateType.error;

  /// Creates a no connection state widget
  const AppStateWidget.noConnection({
    super.key,
    this.title = "Tidak ada koneksi",
    this.subtitle = "Periksa koneksi internet Anda dan coba lagi",
    this.actionText = "Coba Lagi",
    this.onAction,
    this.icon,
    this.iconData,
    this.imagePath,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.iconSize = 48,
    this.imageSize = 120,
    this.iconColor,
    this.iconBackgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.padding = const EdgeInsets.all(24),
    this.spacing = 16,
    this.centered = true,
    this.expanded = true,
    this.child,
  }) : type = AppStateType.noConnection;

  /// Creates a no search results state widget
  const AppStateWidget.noSearch({
    super.key,
    this.title = "Tidak ditemukan",
    this.subtitle = "Coba gunakan kata kunci lain",
    this.icon,
    this.iconData,
    this.imagePath,
    this.actionText,
    this.onAction,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.iconSize = 48,
    this.imageSize = 120,
    this.iconColor,
    this.iconBackgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.padding = const EdgeInsets.all(24),
    this.spacing = 16,
    this.centered = true,
    this.expanded = true,
    this.child,
  }) : type = AppStateType.noSearch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    Widget content = Padding(
      padding: padding,
      child: Column(
        mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: centered ? MainAxisAlignment.center : MainAxisAlignment.start,
        crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          // Icon or Image
          _buildVisual(colors),
          SizedBox(height: spacing),

          // Title
          if (title != null)
            Text(
              title!,
              textAlign: centered ? TextAlign.center : TextAlign.start,
              style: titleStyle ??
                  textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
            ),

          // Subtitle
          if (subtitle != null) ...[
            SizedBox(height: spacing / 2),
            Text(
              subtitle!,
              textAlign: centered ? TextAlign.center : TextAlign.start,
              style: subtitleStyle ??
                  textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.5,
                  ),
            ),
          ],

          // Custom child
          if (child != null) ...[
            SizedBox(height: spacing),
            child!,
          ],

          // Action buttons
          if (actionText != null || secondaryActionText != null) ...[
            SizedBox(height: spacing * 1.5),
            _buildActions(colors),
          ],
        ],
      ),
    );

    if (expanded) {
      return Center(child: content);
    }

    return content;
  }

  Widget _buildVisual(ColorScheme colors) {
    // Custom icon widget takes priority
    if (icon != null) return icon!;

    // Image path (asset, network, SVG)
    if (imagePath != null && imagePath!.isNotEmpty) {
      return AppImage(
        imagePath!,
        width: imageSize,
        height: imageSize,
        fit: BoxFit.contain,
      );
    }

    // Icon with background
    final effectiveIconData = iconData ?? _defaultIconData;
    final effectiveIconColor = iconColor ?? _defaultIconColor(colors);
    final effectiveBgColor = iconBackgroundColor ?? _defaultBackgroundColor(colors);

    return Container(
      width: iconSize * 1.8,
      height: iconSize * 1.8,
      decoration: BoxDecoration(
        color: effectiveBgColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        effectiveIconData,
        size: iconSize,
        color: effectiveIconColor,
      ),
    );
  }

  Widget _buildActions(ColorScheme colors) {
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.w,
      alignment: centered ? WrapAlignment.center : WrapAlignment.start,
      children: [
        if (actionText != null)
          FilledButton(
            onPressed: onAction,
            child: Text(actionText!),
          ),
        if (secondaryActionText != null)
          OutlinedButton(
            onPressed: onSecondaryAction,
            child: Text(secondaryActionText!),
          ),
      ],
    );
  }

  IconData get _defaultIconData {
    return switch (type) {
      AppStateType.empty => Icons.inbox_outlined,
      AppStateType.error => Icons.error_outline_rounded,
      AppStateType.noConnection => Icons.wifi_off_rounded,
      AppStateType.noSearch => Icons.search_off_rounded,
      AppStateType.noPermission => Icons.lock_outline_rounded,
      AppStateType.maintenance => Icons.construction_rounded,
      AppStateType.custom => Icons.info_outline_rounded,
    };
  }

  Color _defaultIconColor(ColorScheme colors) {
    return switch (type) {
      AppStateType.error => colors.error,
      AppStateType.noConnection => colors.error,
      AppStateType.noPermission => colors.tertiary,
      AppStateType.maintenance => colors.secondary,
      _ => colors.primary,
    };
  }

  Color _defaultBackgroundColor(ColorScheme colors) {
    return switch (type) {
      AppStateType.error => colors.errorContainer,
      AppStateType.noConnection => colors.errorContainer,
      AppStateType.noPermission => colors.tertiaryContainer,
      AppStateType.maintenance => colors.secondaryContainer,
      _ => colors.primaryContainer,
    };
  }
}

/// Convenient builders for common state patterns
extension AppStateBuilders on AppStateWidget {
  /// Creates an empty state for a list
  static AppStateWidget emptyList({
    String title = "Daftar kosong",
    String subtitle = "Belum ada item untuk ditampilkan",
    String? actionText,
    VoidCallback? onAction,
  }) {
    return AppStateWidget.empty(
      title: title,
      subtitle: subtitle,
      iconData: Icons.list_alt_rounded,
      actionText: actionText,
      onAction: onAction,
    );
  }

  /// Creates an empty state for favorites
  static AppStateWidget emptyFavorites({
    String title = "Belum ada favorit",
    String subtitle = "Item yang Anda favoritkan akan muncul di sini",
  }) {
    return AppStateWidget.empty(
      title: title,
      subtitle: subtitle,
      iconData: Icons.favorite_border_rounded,
    );
  }

  /// Creates an empty state for notifications
  static AppStateWidget emptyNotifications({
    String title = "Tidak ada notifikasi",
    String subtitle = "Anda akan menerima notifikasi di sini",
  }) {
    return AppStateWidget.empty(
      title: title,
      subtitle: subtitle,
      iconData: Icons.notifications_none_rounded,
    );
  }

  /// Creates an empty state for messages/chat
  static AppStateWidget emptyMessages({
    String title = "Belum ada pesan",
    String subtitle = "Mulai percakapan baru",
    String? actionText,
    VoidCallback? onAction,
  }) {
    return AppStateWidget.empty(
      title: title,
      subtitle: subtitle,
      iconData: Icons.chat_bubble_outline_rounded,
      actionText: actionText,
      onAction: onAction,
    );
  }
}
