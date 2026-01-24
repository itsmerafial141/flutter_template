import "dart:io";

import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:flutter_template/shared/extensions/widget_extension.dart";

/// Image type enum for internal detection
enum _ImageType { svg, network, asset, file }

/// A unified image widget that handles multiple image formats:
/// - SVG (local asset or network)
/// - PNG/JPG/WEBP (local asset)
/// - Network images (http/https URLs)
/// - File images (absolute path)
///
/// The format is automatically detected based on the image path string.
class AppImage extends StatelessWidget {
  /// The image source path. Can be:
  /// - Asset path: "assets/images/logo.png" or "assets/icons/icon.svg"
  /// - Network URL: "https://example.com/image.png"
  /// - File path: "/path/to/image.png"
  final String source;

  /// Width of the image
  final double? width;

  /// Height of the image
  final double? height;

  /// Border radius for the image container
  final BorderRadius? borderRadius;

  /// Box fit for the image
  final BoxFit fit;

  /// Color tint/overlay for the image (useful for SVG icons)
  final Color? color;

  /// Blend mode for the color tint
  final BlendMode? colorBlendMode;

  /// Custom placeholder widget (overrides default shimmer)
  final Widget? placeholder;

  /// Custom error widget (overrides default error icon)
  final Widget? errorWidget;

  /// Alignment of the image within its container
  final Alignment alignment;

  /// Whether to enable memory caching for network images
  final bool enableMemoryCache;

  /// Optional semantic label for accessibility
  final String? semanticLabel;

  /// Optional package name for asset images from packages
  final String? package;

  /// Fade in duration for network images
  final Duration fadeInDuration;

  /// Fade out duration for network images (placeholder)
  final Duration fadeOutDuration;

  const AppImage(
    this.source, {
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.color,
    this.colorBlendMode,
    this.placeholder,
    this.errorWidget,
    this.alignment = Alignment.center,
    this.enableMemoryCache = true,
    this.semanticLabel,
    this.package,
    this.fadeInDuration = const Duration(milliseconds: 300),
    this.fadeOutDuration = const Duration(milliseconds: 300),
  });

  /// Detects the image type based on the source string
  _ImageType get _imageType {
    final lowerSource = source.toLowerCase();

    // Check for network URL
    if (lowerSource.startsWith("http://") || lowerSource.startsWith("https://")) {
      return _ImageType.network;
    }

    // Check for file path (absolute path)
    if (lowerSource.startsWith("/") || lowerSource.contains(":\\")) {
      return _ImageType.file;
    }

    // Check for SVG
    if (lowerSource.endsWith(".svg")) {
      return _ImageType.svg;
    }

    // Default to asset (PNG, JPG, WEBP, etc.)
    return _ImageType.asset;
  }

  /// Checks if the source is an SVG (for network SVGs)
  bool get _isSvg => source.toLowerCase().endsWith(".svg");

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    switch (_imageType) {
      case _ImageType.svg:
        imageWidget = _buildSvgAsset();
      case _ImageType.network:
        imageWidget = _isSvg ? _buildSvgNetwork() : _buildNetworkImage();
      case _ImageType.asset:
        imageWidget = _buildAssetImage();
      case _ImageType.file:
        imageWidget = _buildFileImage();
    }

    // Apply border radius if provided
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: imageWidget);
    }

    return imageWidget;
  }

  /// Builds SVG asset image
  Widget _buildSvgAsset() {
    return SvgPicture.asset(
      source,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      colorFilter: color != null ? ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn) : null,
      semanticsLabel: semanticLabel,
      package: package,
      placeholderBuilder: (_) => _buildPlaceholder(),
    );
  }

  /// Builds SVG network image
  Widget _buildSvgNetwork() {
    return SvgPicture.network(
      source,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      colorFilter: color != null ? ColorFilter.mode(color!, colorBlendMode ?? BlendMode.srcIn) : null,
      semanticsLabel: semanticLabel,
      placeholderBuilder: (_) => _buildPlaceholder(),
    );
  }

  /// Builds network image using CachedNetworkImage
  Widget _buildNetworkImage() {
    return CachedNetworkImage(
      imageUrl: source,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      memCacheWidth: enableMemoryCache && width != null ? (width! * 2).toInt() : null,
      memCacheHeight: enableMemoryCache && height != null ? (height! * 2).toInt() : null,
      placeholder: (_, __) => _buildPlaceholder(),
      errorWidget: (_, __, ___) => _buildErrorWidget(),
    );
  }

  /// Builds local asset image
  Widget _buildAssetImage() {
    return Image.asset(
      source,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      semanticLabel: semanticLabel,
      package: package,
      errorBuilder: (_, __, ___) => _buildErrorWidget(),
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) return child;
        return AnimatedSwitcher(
          duration: fadeInDuration,
          child: frame != null ? child : _buildPlaceholder(),
        );
      },
    );
  }

  /// Builds file image
  Widget _buildFileImage() {
    return Image.file(
      File(source),
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      color: color,
      colorBlendMode: colorBlendMode,
      semanticLabel: semanticLabel,
      errorBuilder: (_, __, ___) => _buildErrorWidget(),
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) return child;
        return AnimatedSwitcher(
          duration: fadeInDuration,
          child: frame != null ? child : _buildPlaceholder(),
        );
      },
    );
  }

  /// Builds the placeholder widget (shimmer by default)
  Widget _buildPlaceholder() {
    if (placeholder != null) return placeholder!;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: borderRadius,
      ),
    ).shimmer;
  }

  /// Builds the error widget (broken image icon by default)
  Widget _buildErrorWidget() {
    if (errorWidget != null) return errorWidget!;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: borderRadius,
      ),
      child: Icon(
        Icons.broken_image_outlined,
        size: _errorIconSize,
        color: Colors.grey.shade400,
      ),
    );
  }

  /// Calculates appropriate error icon size based on container dimensions
  double get _errorIconSize {
    if (width != null && height != null) {
      final minDimension = width! < height! ? width! : height!;
      return (minDimension * 0.4).clamp(16.0, 48.0);
    }
    if (width != null) return (width! * 0.4).clamp(16.0, 48.0);
    if (height != null) return (height! * 0.4).clamp(16.0, 48.0);
    return 24.0;
  }
}

/// Extension for convenient AppImage creation
extension AppImageExtension on String {
  /// Creates an AppImage widget from this string path
  AppImage toImage({
    double? width,
    double? height,
    BorderRadius? borderRadius,
    BoxFit fit = BoxFit.cover,
    Color? color,
    BlendMode? colorBlendMode,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return AppImage(
      this,
      width: width,
      height: height,
      borderRadius: borderRadius,
      fit: fit,
      color: color,
      colorBlendMode: colorBlendMode,
      placeholder: placeholder,
      errorWidget: errorWidget,
    );
  }
}
