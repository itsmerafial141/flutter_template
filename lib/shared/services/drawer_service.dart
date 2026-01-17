import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:get/get.dart";

/// DrawerService centralizes reusable bottom sheets across the app.
/// It mirrors the ergonomics of DialogService but for modal sheets.
class DrawerService extends GetxService {
  static DrawerService get instance {
    if (Get.isRegistered<DrawerService>()) return Get.find<DrawerService>();
    return Get.put(DrawerService());
  }

  /// Base API to show any widget as a styled bottom sheet.
  /// Wraps the child with a consistent container (rounded, padded, safe area).
  Future<T?> show<T>({
    required Widget child,
    bool isScrollControlled = true,
    bool enableDrag = true,
    bool isDismissible = true,
  }) {
    return Get.bottomSheet<T>(
      _SheetScaffold(child: child),
      isScrollControlled: isScrollControlled,
      enableDrag: enableDrag,
      isDismissible: isDismissible,
      backgroundColor: Colors.transparent,
    );
  }
}

/// Standardized sheet scaffold for consistent look & feel.
class _SheetScaffold extends StatelessWidget {
  final Widget child;
  const _SheetScaffold({required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.18),
            blurRadius: 24.r,
            offset: Offset(0, -8.w),
          ),
        ],
        // border: Border.all(color: colors.outlineVariant, width: 0.5.w),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grab handle
          Container(
            width: 40.w,
            height: 4.w,
            margin: EdgeInsets.only(top: 10.w, bottom: 8.w),
            decoration: BoxDecoration(
              color: colors.onSurfaceVariant.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          // Let content define height; avoid forcing full-screen
          child,
        ],
      ),
    );
  }
}
