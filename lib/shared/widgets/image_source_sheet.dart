import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";
import "package:get/get.dart";

class ImageSourceSheet extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const ImageSourceSheet({super.key, required this.onCamera, required this.onGallery});

  // Provide a BuildContext for helper methods
  BuildContext get context => Get.context!;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.w, 16.w, 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Add Image".tr,
            style: AppFonts.montserratSemiBold16.copyWith(color: colors.onSurface),
          ),
          12.verticalSpaceFromWidth,
          _optionTile(
            icon: CupertinoIcons.camera_fill,
            label: "Take a photo".tr,
            color: colors.primary,
            onTap: onCamera,
          ),
          10.verticalSpaceFromWidth,
          _optionTile(
            icon: CupertinoIcons.photo_fill_on_rectangle_fill,
            label: "Choose from gallery".tr,
            color: colors.onSurfaceVariant,
            onTap: onGallery,
          ),
          8.verticalSpaceFromWidth,
          Align(
            child: TextButton(onPressed: () => Get.back(), child: Text("Cancel".tr)),
          ),
        ],
      ),
    );
  }

  Widget _optionTile({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant, width: 0.5.w),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(icon, size: 18.w, color: color),
            ),
            12.horizontalSpace,
            Expanded(
              child: Text(
                label,
                style: AppFonts.montserratMedium14.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: 16.w,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
