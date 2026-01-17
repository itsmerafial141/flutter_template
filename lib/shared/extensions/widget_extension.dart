import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:shimmer/shimmer.dart";

extension WidgetExtension on Widget {
  Widget get shimmer {
    final context = Get.context;
    if (context == null) {
      // Fallback colors if context is not available
      return Shimmer.fromColors(
        baseColor: const Color(0xFFE0E0E0),
        highlightColor: const Color(0xFFF5F5F5),
        child: this,
      );
    }

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Theme-aware shimmer for better contrast in light/dark
    final baseColor = theme.brightness == Brightness.dark
        ? colors.surfaceContainerHighest
        : colors.surfaceContainerHighest;
    final highlightColor = theme.brightness == Brightness.dark
        ? colors.onSurface.withValues(alpha: 0.06)
        : colors.surface;

    return Shimmer.fromColors(baseColor: baseColor, highlightColor: highlightColor, child: this);
  }
}
