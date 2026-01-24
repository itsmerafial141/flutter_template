import "dart:ui";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";
import "package:get/get.dart";

class DialogService extends GetxService {
  BuildContext get context => Get.context!;
  static DialogService get find => Get.find();
  Future<DialogService> init() async => this;

  /// A private helper to show any dialog widget with the global glassmorphism effect.
  Future<void> showGlobalDialog({required Widget dialogContent, bool barrierDismissible = true}) {
    return Get.generalDialog(
      barrierDismissible: barrierDismissible,
      barrierLabel: "Dialog",
      barrierColor: Get.context != null
          ? Theme.of(context).colorScheme.scrim.withValues(alpha: 0.5)
          : Colors.black.withValues(alpha: 0.25),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, __, ___) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
          child: Center(child: dialogContent),
        );
      },
    );
  }

  /// A reusable text input dialog for simple user feedback or prompts.
  Future<void> showTextInputDialog({
    required String title,
    required String hintText,
    int maxLines = 5,
    String confirmText = "Send",
    String cancelText = "Cancel",
    TextEditingController? controller,
    VoidCallback? onCancel,
    required ValueChanged<String> onSubmit,
  }) async {
    final dialog = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final TextEditingController ctrl = controller ?? TextEditingController();
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    style: AppFonts.montserratBold18.copyWith(color: colors.onSurface),
                    textAlign: TextAlign.center,
                  ),
                  16.verticalSpaceFromWidth,
                  TextField(
                    controller: ctrl,
                    maxLines: maxLines,
                    decoration: InputDecoration(hintText: hintText),
                  ),
                  24.verticalSpaceFromWidth,
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onCancel ?? () => Get.back(),
                          child: Text(cancelText),
                        ),
                      ),
                      16.horizontalSpace,
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final text = ctrl.text.trim();
                            onSubmit(text);
                          },
                          child: Text(confirmText),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialog);
  }

  /// Shows a customizable confirmation dialog with two buttons.
  Future<void> showConfirmationDialog({
    required String title,
    required String content,
    required VoidCallback onConfirm,
    String confirmText = "Confirm",
    String cancelText = "Cancel",
    Color? confirmButtonColor,
    IconData icon = CupertinoIcons.exclamationmark_triangle,
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final Color confirmColor = confirmButtonColor ?? colors.primary;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 48.w, color: confirmColor),
                  16.verticalSpaceFromWidth,
                  Text(
                    title,
                    style: AppFonts.montserratBold18.copyWith(color: colors.onSurface),
                    textAlign: TextAlign.center,
                  ),
                  8.verticalSpaceFromWidth,
                  Text(
                    content,
                    textAlign: TextAlign.center,
                    style: AppFonts.montserratRegular14.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  24.verticalSpaceFromWidth,
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(onPressed: () => Get.back(), child: Text(cancelText)),
                      ),
                      16.horizontalSpace,
                      Expanded(
                        child: ElevatedButton(
                          onPressed: onConfirm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: confirmColor,
                            foregroundColor: colors.onPrimary,
                          ),
                          child: Text(confirmText),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget);
  }

  /// Shows a simple info or success dialog with a single button.
  Future<void> showInfoDialog({
    required String title,
    required String content,
    String buttonText = "OK",
    VoidCallback? onConfirm,
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.checkmark_seal_fill, size: 48.w, color: colors.tertiary),
                  16.verticalSpaceFromWidth,
                  Text(title, style: AppFonts.montserratBold18.copyWith(color: colors.onSurface)),
                  8.verticalSpaceFromWidth,
                  Text(
                    content,
                    textAlign: TextAlign.center,
                    style: AppFonts.montserratRegular14.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  24.verticalSpaceFromWidth,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onConfirm ?? () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.tertiary,
                        foregroundColor: colors.onTertiary,
                      ),
                      child: Text(buttonText),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget);
  }

  /// Shows a simple error dialog with a single button.
  Future<void> showErrorDialog({
    String title = "Terjadi Kesalahan",
    required String content,
    String buttonText = "Tutup",
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.xmark_octagon_fill, size: 48.w, color: colors.error),
                  16.verticalSpaceFromWidth,
                  Text(title, style: AppFonts.montserratBold18.copyWith(color: colors.onSurface)),
                  8.verticalSpaceFromWidth,
                  Text(
                    content,
                    textAlign: TextAlign.center,
                    style: AppFonts.montserratRegular14.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  24.verticalSpaceFromWidth,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.error,
                        foregroundColor: colors.onError,
                      ),
                      child: Text(buttonText),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget);
  }

  /// Shows a non-dismissible loading dialog.
  Future<void> showLoadingDialog({String message = "Loading..."}) {
    final dialogWidget = Builder(
      builder: (context) {
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [CircularProgressIndicator()],
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget);
  }

  /// Shows a success payment dialog with custom styling and navigation.
  Future<void> showSuccessPaymentDialog({
    required String orderId,
    required String amount,
    required VoidCallback onContinue,
    bool isCOD = false,
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        return PopScope(
          canPop: false,
          child: Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
            backgroundColor: colors.surface,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: BoxDecoration(
                        color: colors.tertiary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.checkmark_circle_fill,
                        size: 48.w,
                        color: colors.tertiary,
                      ),
                    ),
                    20.verticalSpaceFromWidth,
                    Text(
                      isCOD ? "Pesanan Berhasil Dibuat!" : "Pembayaran Berhasil Dibuat!",
                      style: AppFonts.montserratBold18.copyWith(
                        color: colors.onSurface,
                        fontSize: 20.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    12.verticalSpaceFromWidth,
                    Text(
                      isCOD
                          ? "Pesanan Anda akan segera diproses. Silakan lakukan pembayaran saat barang diterima di outlet."
                          : "Pesanan Anda sedang diproses. Silakan lanjutkan pembayaran untuk menyelesaikan transaksi.",
                      textAlign: TextAlign.center,
                      style: AppFonts.montserratRegular14.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                    24.verticalSpaceFromWidth,
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          if (!isCOD) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "ID Pesanan",
                                  style: AppFonts.montserratRegular14.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  orderId,
                                  style: AppFonts.montserratSemiBold14.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                              ],
                            ),
                            12.verticalSpaceFromWidth,
                            Divider(color: colors.outlineVariant.withValues(alpha: 0.3), height: 1),
                            12.verticalSpaceFromWidth,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Pembayaran",
                                  style: AppFonts.montserratRegular14.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  amount,
                                  style: AppFonts.montserratBold14.copyWith(color: colors.tertiary),
                                ),
                              ],
                            ),
                          ] else ...[
                            Container(
                              padding: EdgeInsets.all(12.w),
                              decoration: BoxDecoration(
                                color: Colors.amber.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.info_circle_fill,
                                    color: Colors.amber.shade700,
                                    size: 20.w,
                                  ),
                                  12.horizontalSpace,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Bayar di Tempat (COD)",
                                          style: AppFonts.montserratSemiBold12.copyWith(
                                            color: Colors.amber.shade900,
                                          ),
                                        ),
                                        4.verticalSpaceFromWidth,
                                        Text(
                                          "Pembayaran sejumlah $amount akan dilakukan saat barang diterima",
                                          style: AppFonts.montserratRegular12.copyWith(
                                            color: Colors.amber.shade800,
                                            height: 1.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    28.verticalSpaceFromWidth,
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.tertiary,
                          foregroundColor: colors.onTertiary,
                        ),
                        child: Text(isCOD ? "Lihat Riwayat Pesanan" : "Lanjutkan Pembayaran"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget, barrierDismissible: false);
  }

  /// Shows a pay term (credit) payment success dialog.
  Future<void> showPayTermDialog({
    required String amount,
    required VoidCallback onContinue,
    int? paymentTermDays,
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final daysText = paymentTermDays != null ? "$paymentTermDays hari" : "sesuai ketentuan";
        return PopScope(
          canPop: false,
          child: Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
            backgroundColor: colors.surface,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.calendar_badge_plus,
                        size: 48.w,
                        color: Colors.blue.shade600,
                      ),
                    ),
                    20.verticalSpaceFromWidth,
                    Text(
                      "Pesanan Berhasil Dibuat!",
                      style: AppFonts.montserratBold18.copyWith(
                        color: colors.onSurface,
                        fontSize: 20.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    12.verticalSpaceFromWidth,
                    Text(
                      "Pesanan Anda akan segera diproses dengan metode pembayaran tempo. Pembayaran dapat dilakukan dalam jangka waktu yang telah disepakati.",
                      textAlign: TextAlign.center,
                      style: AppFonts.montserratRegular14.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                    24.verticalSpaceFromWidth,
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Total Pembayaran",
                                style: AppFonts.montserratRegular14.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                amount,
                                style: AppFonts.montserratBold14.copyWith(
                                  color: Colors.blue.shade600,
                                ),
                              ),
                            ],
                          ),
                          16.verticalSpaceFromWidth,
                          Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: Colors.blue.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  CupertinoIcons.clock_fill,
                                  color: Colors.blue.shade700,
                                  size: 20.w,
                                ),
                                12.horizontalSpace,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Pembayaran Tempo",
                                        style: AppFonts.montserratSemiBold12.copyWith(
                                          color: Colors.blue.shade900,
                                        ),
                                      ),
                                      4.verticalSpaceFromWidth,
                                      Text(
                                        "Jatuh tempo pembayaran dalam $daysText setelah barang diterima",
                                        style: AppFonts.montserratRegular12.copyWith(
                                          color: Colors.blue.shade800,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    28.verticalSpaceFromWidth,
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade600,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text("Lihat Riwayat Pesanan"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget, barrierDismissible: false);
  }

  /// Dismisses the currently open dialog.
  void close() {
    if (Get.isSnackbarOpen) Get.close(1);
    if (Get.isDialogOpen ?? false) Get.back();
  }

  /// Shows a dialog with three actions (e.g., primary, secondary, cancel).
  Future<void> showTripleChoiceDialog({
    required String title,
    required String content,
    required String primaryText,
    required VoidCallback onPrimary,
    required String secondaryText,
    required VoidCallback onSecondary,
    String cancelText = "Cancel",
    VoidCallback? onCancel,
    IconData icon = CupertinoIcons.cloud_upload,
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    final dialogWidget = Builder(
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final Color primaryC = primaryColor ?? colors.primary;
        final Color secondaryC = secondaryColor ?? colors.onSurfaceVariant;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: colors.surface,
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(icon, size: 48.w, color: primaryC),
                  16.verticalSpaceFromWidth,
                  Text(
                    title,
                    style: AppFonts.montserratBold18.copyWith(color: colors.onSurface),
                    textAlign: TextAlign.center,
                  ),
                  8.verticalSpaceFromWidth,
                  Text(
                    content,
                    textAlign: TextAlign.center,
                    style: AppFonts.montserratRegular14.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  24.verticalSpaceFromWidth,
                  // Primary action
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onPrimary,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryC,
                        foregroundColor: colors.onPrimary,
                      ),
                      child: Text(primaryText),
                    ),
                  ),
                  12.verticalSpaceFromWidth,
                  // Secondary action
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onSecondary,
                      style: OutlinedButton.styleFrom(foregroundColor: secondaryC),
                      child: Text(secondaryText),
                    ),
                  ),
                  12.verticalSpaceFromWidth,
                  // Cancel action
                  TextButton(onPressed: onCancel ?? () => Get.back(), child: Text(cancelText)),
                ],
              ),
            ),
          ),
        );
      },
    );
    return showGlobalDialog(dialogContent: dialogWidget);
  }
}
