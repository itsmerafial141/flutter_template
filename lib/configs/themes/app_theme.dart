import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/colors/app_color.dart";
import "package:flutter_template/configs/fonts/app_fonts.dart";

class AppTheme {
  // Font family constant
  static const String fontFamily = "Montserrat";

  // Text theme with Montserrat font using AppFonts
  static TextTheme get textTheme => TextTheme(
    displayLarge: AppFonts.montserratRegular40.copyWith(fontSize: 57.sp, letterSpacing: -0.25),
    displayMedium: AppFonts.montserratRegular40.copyWith(fontSize: 45.sp),
    displaySmall: AppFonts.montserratRegular36,
    headlineLarge: AppFonts.montserratRegular32,
    headlineMedium: AppFonts.montserratRegular28,
    headlineSmall: AppFonts.montserratRegular24,
    titleLarge: AppFonts.montserratMedium22,
    titleMedium: AppFonts.montserratMedium16.copyWith(letterSpacing: 0.15.sp),
    titleSmall: AppFonts.montserratMedium14.copyWith(letterSpacing: 0.1.sp),
    bodyLarge: AppFonts.montserratRegular14.copyWith(letterSpacing: 0.5.sp),
    bodyMedium: AppFonts.montserratRegular14.copyWith(letterSpacing: 0.25.sp),
    bodySmall: AppFonts.montserratRegular12.copyWith(letterSpacing: 0.4.sp),
    labelLarge: AppFonts.montserratMedium14.copyWith(letterSpacing: 0.1.sp),
    labelMedium: AppFonts.montserratMedium12.copyWith(letterSpacing: 0.5.sp),
    labelSmall: AppFonts.montserratMedium11.copyWith(letterSpacing: 0.5.sp),
  );

  // Light theme
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: false,
    brightness: Brightness.light,
    fontFamily: fontFamily,
    textTheme: textTheme,
    datePickerTheme: DatePickerThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      headerBackgroundColor: AppColor.white,
      headerForegroundColor: AppColor.textPrimary,
      headerHeadlineStyle: AppFonts.montserratSemiBold16.copyWith(color: AppColor.textPrimary),
      headerHelpStyle: AppFonts.montserratRegular12.copyWith(color: AppColor.textSecondary),
      weekdayStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textSecondary),
      yearStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textPrimary),
      dayStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textPrimary),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColor.textSecondary.withValues(alpha: 0.4);
        }
        if (states.contains(WidgetState.selected)) {
          return AppColor.textOnPrimary;
        }
        return AppColor.textPrimary;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primary;
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColor.primary.withValues(alpha: 0.08);
        }
        return Colors.transparent;
      }),
      todayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColor.textSecondary.withValues(alpha: 0.4);
        }
        if (states.contains(WidgetState.selected)) {
          return AppColor.primary;
        }
        return AppColor.textPrimary;
      }),
      todayBackgroundColor: WidgetStatePropertyAll(AppColor.primary.withValues(alpha: 0.10)),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.primary,
      foregroundColor: AppColor.textOnPrimary,
      extendedTextStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      iconSize: 24.w,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99.r)),
      disabledElevation: 0,
      elevation: 0,
      highlightElevation: 0,
      splashColor: AppColor.white.withValues(alpha: 0.1),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: AppColor.white,
      filled: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      labelStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      hintStyle: textTheme.bodyMedium?.copyWith(color: AppColor.disable),
      errorStyle: textTheme.bodySmall?.copyWith(color: AppColor.danger),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.disableLight, width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.primary, width: 1.w),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.disableLight, width: 1.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.danger, width: 1.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.danger, width: 1.w),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.disableLight, width: 1.w),
      ),
      iconColor: AppColor.textSecondary,
      suffixIconColor: AppColor.textSecondary,
      prefixIconColor: AppColor.textSecondary,
      counterStyle: textTheme.bodySmall?.copyWith(color: AppColor.textSecondary),
      errorMaxLines: 2,
      prefixStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      suffixStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      helperStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      floatingLabelStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      alignLabelWithHint: true,
      prefixIconConstraints: BoxConstraints(maxWidth: 48.w, minHeight: 46.w),
      suffixIconConstraints: BoxConstraints(maxWidth: 48.w, minHeight: 46.w),
    ),
    textSelectionTheme: const TextSelectionThemeData(cursorColor: AppColor.primary),
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColor.primary,
      onPrimary: AppColor.textOnPrimary,
      primaryContainer: AppColor.primaryLight,
      onPrimaryContainer: AppColor.black,
      secondary: Color(0xFF6B7280),
      onSecondary: AppColor.textOnPrimary,
      secondaryContainer: Color(0xFFE5E7EB),
      onSecondaryContainer: AppColor.black,
      tertiary: AppColor.success,
      onTertiary: AppColor.textOnPrimary,
      tertiaryContainer: Color(0xFFE8F5E9),
      onTertiaryContainer: AppColor.black,
      error: AppColor.danger,
      onError: AppColor.white,
      errorContainer: AppColor.dangerLight,
      onErrorContainer: AppColor.black,
      surface: AppColor.white,
      onSurface: AppColor.black,
      surfaceContainerHighest: Color(0xFFF3F4F6),
      onSurfaceVariant: AppColor.textSecondary,
      outline: Color(0xFFE5E7EB),
      outlineVariant: Color(0xFFD1D5DB),
      shadow: Color(0xFF000000),
      scrim: Color(0x80000000),
      inverseSurface: Color(0xFF111827),
      onInverseSurface: AppColor.white,
      inversePrimary: AppColor.primaryDark,
      surfaceTint: AppColor.primary,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: AppColor.white,
      foregroundColor: AppColor.black,
      titleTextStyle: AppFonts.montserratSemiBold22.copyWith(color: AppColor.black),
      iconTheme: const IconThemeData(color: AppColor.black),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.white,
        disabledBackgroundColor: AppColor.disableLight,
        disabledForegroundColor: AppColor.disable,
        textStyle: AppFonts.montserratSemiBold16,
        minimumSize: Size(double.infinity, 48.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: AppFonts.montserratMedium12.copyWith(
          color: AppColor.primary,
          decoration: TextDecoration.underline,
          decorationColor: AppColor.primary,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.textPrimary,
        textStyle: AppFonts.montserratSemiBold16,
        minimumSize: Size(double.infinity, 48.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(color: AppColor.disableLight, width: 1.w),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      checkColor: const WidgetStatePropertyAll(AppColor.white),
      fillColor: const WidgetStatePropertyAll(Colors.transparent),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
      side: BorderSide(color: AppColor.disable, width: 1.w),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColor.white,
        disabledBackgroundColor: AppColor.disableLight,
        disabledIconColor: AppColor.disable,
        textStyle: AppFonts.montserratSemiBold16,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        elevation: 0,
        shadowColor: Colors.transparent,
        backgroundColor: AppColor.primary,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      borderRadius: BorderRadius.circular(4.r),
      strokeCap: StrokeCap.round,
      constraints: BoxConstraints.tight(Size.square(24.w)),
      strokeWidth: 3.r,
    ),
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: AppColor.white,
      childrenPadding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      iconColor: AppColor.primary,
      collapsedIconColor: AppColor.textSecondary,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
      collapsedShape: const Border.fromBorderSide(BorderSide.none),
      shape: const Border.fromBorderSide(BorderSide.none),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      iconColor: AppColor.textSecondary,
      textColor: AppColor.textPrimary,
      dense: false,
      horizontalTitleGap: 12.w,
      minLeadingWidth: 24.w,
      minVerticalPadding: 10.w,
    ),
    dividerTheme: DividerThemeData(
      color: AppColor.disableLight.withValues(alpha: .2),
      thickness: 1 / 1.w,
      space: 16.w,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColor.surfaceVariant,
      selectedColor: AppColor.primary.withValues(alpha: 0.12),
      disabledColor: AppColor.disableLight,
      secondarySelectedColor: AppColor.primary.withValues(alpha: 0.16),
      labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
      labelStyle: AppFonts.montserratMedium12,
      side: BorderSide(color: AppColor.outline, width: 1.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.w),
      shadowColor: Colors.transparent,
      elevation: 0,
      pressElevation: 0,
      selectedShadowColor: Colors.transparent,
      showCheckmark: false,
      brightness: Brightness.light,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColor.primary,
      unselectedItemColor: AppColor.textSecondary,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: AppFonts.montserratMedium12,
      unselectedLabelStyle: AppFonts.montserratMedium12,
      selectedIconTheme: IconThemeData(size: 24.w, color: AppColor.primary),
      unselectedIconTheme: IconThemeData(size: 24.w, color: AppColor.textSecondary),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColor.primary,
      unselectedLabelColor: AppColor.textSecondary,
      labelStyle: AppFonts.montserratMedium14,
      unselectedLabelStyle: AppFonts.montserratMedium14,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColor.primary, width: 2),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: AppColor.outline,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(AppColor.primary),
      trackColor: WidgetStatePropertyAll(AppColor.primary.withValues(alpha: .2)),
    ),
    snackBarTheme: const SnackBarThemeData(backgroundColor: AppColor.white),
    scaffoldBackgroundColor: AppColor.white,
  );

  // Dark theme
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    fontFamily: fontFamily,
    textTheme: textTheme,
    datePickerTheme: DatePickerThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      headerBackgroundColor: AppColor.shadow.withValues(alpha: 0.12),
      headerForegroundColor: AppColor.textOnPrimary,
      headerHeadlineStyle: AppFonts.montserratSemiBold16.copyWith(color: AppColor.textOnPrimary),
      headerHelpStyle: AppFonts.montserratRegular12.copyWith(color: AppColor.textOnPrimary),
      weekdayStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textOnPrimary),
      yearStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textOnPrimary),
      dayStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.white),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColor.disable;
        }
        if (states.contains(WidgetState.selected)) {
          return AppColor.textOnPrimary;
        }
        return AppColor.white;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColor.primary;
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColor.primary.withValues(alpha: 0.16);
        }
        return Colors.transparent;
      }),
      todayForegroundColor: const WidgetStatePropertyAll(AppColor.primary),
      todayBackgroundColor: WidgetStatePropertyAll(AppColor.primary.withValues(alpha: 0.12)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: const Color(0xFF1E1E1E), // surfaceContainerHighest dark
      filled: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      labelStyle: textTheme.bodyMedium?.copyWith(color: AppColor.white.withValues(alpha: 0.7)),
      hintStyle: textTheme.bodyMedium?.copyWith(color: AppColor.white.withValues(alpha: 0.5)),
      errorStyle: textTheme.bodySmall?.copyWith(color: AppColor.danger),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.outline.withValues(alpha: 0.6), width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.primary, width: 1.w),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.outline.withValues(alpha: 0.6), width: 1.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.danger, width: 1.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.danger, width: 1.w),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColor.outline.withValues(alpha: 0.4), width: 1.w),
      ),
      iconColor: AppColor.textSecondary,
      suffixIconColor: AppColor.textSecondary,
      prefixIconColor: AppColor.textSecondary,
      counterStyle: textTheme.bodySmall?.copyWith(color: AppColor.textSecondary),
      errorMaxLines: 2,
      prefixStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      suffixStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      helperStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      floatingLabelStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textSecondary),
      alignLabelWithHint: true,
      prefixIconConstraints: BoxConstraints(maxWidth: 48.w, minHeight: 46.w),
      suffixIconConstraints: BoxConstraints(maxWidth: 48.w, minHeight: 46.w),
    ),
    textSelectionTheme: const TextSelectionThemeData(cursorColor: AppColor.primary),
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: AppColor.primary,
      onPrimary: AppColor.textOnPrimary,
      primaryContainer: AppColor.primaryDark,
      onPrimaryContainer: AppColor.white,
      secondary: Color(0xFF9CA3AF),
      onSecondary: AppColor.black,
      secondaryContainer: Color(0xFF2A2F36),
      onSecondaryContainer: AppColor.white,
      tertiary: AppColor.successLight,
      onTertiary: AppColor.black,
      tertiaryContainer: Color(0xFF1B2A1B),
      onTertiaryContainer: AppColor.successLight,
      error: AppColor.danger,
      onError: AppColor.white,
      errorContainer: AppColor.dangerDark,
      onErrorContainer: AppColor.white,
      surface: AppColor.black,
      onSurface: AppColor.white,
      surfaceContainerHighest: Color(0xFF1E1E1E),
      onSurfaceVariant: Color(0xFFB0B6BE),
      outline: Color(0xFF2F333A),
      outlineVariant: Color(0xFF3F444C),
      shadow: Color(0xFF000000),
      scrim: Color(0x99000000),
      inverseSurface: AppColor.white,
      onInverseSurface: AppColor.black,
      inversePrimary: AppColor.primaryLight,
      surfaceTint: AppColor.primary,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.primary,
      foregroundColor: AppColor.textOnPrimary,
      extendedTextStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      iconSize: 24.w,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99.r)),
      disabledElevation: 0,
      elevation: 0,
      highlightElevation: 0,
      splashColor: AppColor.white.withValues(alpha: 0.1),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      backgroundColor: AppColor.black,
      foregroundColor: AppColor.white,
      titleTextStyle: AppFonts.montserratSemiBold22.copyWith(color: AppColor.white),
      iconTheme: const IconThemeData(color: AppColor.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.white,
        textStyle: AppFonts.montserratSemiBold16,
        minimumSize: Size(double.infinity, 48.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: AppFonts.montserratMedium12.copyWith(decoration: TextDecoration.underline),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColor.shadow.withValues(alpha: 0.10),
        foregroundColor: AppColor.textOnPrimary,
        textStyle: AppFonts.montserratSemiBold16,
        minimumSize: Size(double.infinity, 48.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(color: AppColor.outline, width: 1.w),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColor.white,
        disabledBackgroundColor: AppColor.disableLight,
        disabledIconColor: AppColor.disable,
        textStyle: AppFonts.montserratSemiBold16,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      borderRadius: BorderRadius.circular(4.r),
      strokeCap: StrokeCap.round,
      constraints: BoxConstraints.tight(Size.square(24.w)),
      strokeWidth: 3.r,
    ),
    expansionTileTheme: ExpansionTileThemeData(
      backgroundColor: AppColor.shadow.withValues(alpha: 0.02),
      collapsedBackgroundColor: AppColor.shadow.withValues(alpha: 0.02),
      childrenPadding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      iconColor: AppColor.primary,
      collapsedIconColor: AppColor.textSecondary,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
      collapsedShape: const Border.fromBorderSide(BorderSide.none),
      shape: const Border.fromBorderSide(BorderSide.none),
    ),
    cardTheme: CardThemeData(
      color: AppColor.shadow.withValues(alpha: 0.10),
      elevation: 0,
      margin: EdgeInsets.zero,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
      iconColor: AppColor.textSecondary,
      textColor: AppColor.textOnPrimary,
      dense: false,
      horizontalTitleGap: 12.w,
      minLeadingWidth: 24.w,
      minVerticalPadding: 10.w,
    ),
    dividerTheme: DividerThemeData(
      color: AppColor.disableLight.withValues(alpha: .05),
      thickness: 1 / 1.w,
      space: 16.w,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColor.shadow.withValues(alpha: 0.10),
      selectedColor: AppColor.primary.withValues(alpha: 0.18),
      disabledColor: AppColor.disableDark,
      secondarySelectedColor: AppColor.primary.withValues(alpha: 0.22),
      labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
      labelStyle: AppFonts.montserratMedium12.copyWith(color: AppColor.textOnPrimary),
      side: BorderSide(color: AppColor.outline, width: 1.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.w),
      shadowColor: Colors.transparent,
      elevation: 0,
      pressElevation: 0,
      selectedShadowColor: Colors.transparent,
      showCheckmark: false,
      brightness: Brightness.dark,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColor.primary,
      unselectedItemColor: AppColor.textSecondary,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: AppFonts.montserratMedium12,
      unselectedLabelStyle: AppFonts.montserratMedium12,
      selectedIconTheme: IconThemeData(size: 24.w, color: AppColor.primary),
      unselectedIconTheme: IconThemeData(size: 24.w, color: AppColor.textSecondary),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColor.primary,
      unselectedLabelColor: AppColor.textSecondary,
      labelStyle: AppFonts.montserratMedium14,
      unselectedLabelStyle: AppFonts.montserratMedium14,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColor.primary, width: 2),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: AppColor.outline,
    ),
    snackBarTheme: const SnackBarThemeData(backgroundColor: AppColor.disableDark),
    scaffoldBackgroundColor: const Color.fromARGB(255, 19, 19, 19),
  );

  // Helper method to get text style with custom weight
  static TextStyle? getTextStyle(
    BuildContext context,
    TextStyle? baseStyle, {
    FontWeight? fontWeight,
    Color? color,
    double? fontSize,
  }) {
    return baseStyle?.copyWith(
      fontFamily: fontFamily,
      fontWeight: fontWeight,
      color: color,
      fontSize: fontSize,
    );
  }
}
