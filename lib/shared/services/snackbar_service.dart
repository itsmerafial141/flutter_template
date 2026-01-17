import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/colors/app_color.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";
import "package:get/get.dart";

/// SnackbarService centralizes app snackbars for a consistent look & feel.
class SnackbarService extends GetxService {
  BuildContext get context => Get.context!;

  static SnackbarService get instance {
    if (Get.isRegistered<SnackbarService>()) return Get.find<SnackbarService>();
    return Get.put(SnackbarService(), permanent: true);
  }

  /// Show a standardized snackbar with optional action button.
  void show({
    required String message,
    required IconData icon,
    Color? color,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 2),
    SnackPosition position = SnackPosition.TOP,
  }) {
    if (Get.isSnackbarOpen) return;
    Get.snackbar(
      "",
      "",
      titleText: const SizedBox.shrink(),
      messageText: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              color: (color ?? Theme.of(context).colorScheme.onSurface).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 18.w,
              color: (color ?? Theme.of(context).colorScheme.onSurface),
            ),
          ),
          12.horizontalSpace,
          Expanded(child: Text(message, style: AppFonts.montserratMedium14)),
          if (actionLabel != null)
            TextButton(
              onPressed: () {
                // Close current snackbar first for immediate feedback
                Get.closeCurrentSnackbar();
                HapticFeedback.lightImpact();
                onAction?.call();
              },
              child: Text(
                actionLabel,
                style: AppFonts.montserratSemiBold12.copyWith(
                  color: Theme.of(context).colorScheme.inversePrimary,
                  letterSpacing: 0.5,
                ),
              ),
            ),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.onInverseSurface,
      borderRadius: 12.r,
      margin: EdgeInsets.all(16.w),
      duration: duration,
      snackPosition: position,
      boxShadows: [
        BoxShadow(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          blurRadius: 10.0,
          offset: Offset(0, 4.w),
        ),
      ],
    );
  }

  /// Close the currently visible snackbar, if any.
  void close() {
    Get.closeCurrentSnackbar();
  }

  // Convenience helpers for common variants to reduce repetition
  void success(
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 2),
    SnackPosition position = SnackPosition.TOP,
  }) {
    show(
      message: message,
      icon: Icons.check_circle_outline,
      color: AppColor.success,
      actionLabel: actionLabel,
      onAction: onAction,
      duration: duration,
      position: position,
    );
  }

  void error(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackPosition position = SnackPosition.TOP,
  }) {
    show(
      message: message,
      icon: Icons.error_outline,
      color: AppColor.danger,
      duration: duration,
      position: position,
    );
  }

  void info(
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 2),
    SnackPosition position = SnackPosition.TOP,
  }) {
    show(
      message: message,
      icon: Icons.info_outline,
      color: AppColor.info,
      actionLabel: actionLabel,
      onAction: onAction,
      duration: duration,
      position: position,
    );
  }
}
