import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/colors/app_color.dart";
import "package:get/get.dart";

class AppFonts {
  AppFonts._();

  // Font family constant
  static const String fontFamily = "Montserrat";

  // Font weight constants for easy access
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // Helper method to get text color based on theme
  static Color get textColor {
    final isDark = Get.isDarkMode;
    return isDark ? AppColor.textDisabled : AppColor.textPrimary;
  }

  //* Text 4
  static TextStyle get montserratRegular4 => TextStyle(
    fontSize: 4.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium4 => TextStyle(
    fontSize: 4.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold4 => TextStyle(
    fontSize: 4.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold4 => TextStyle(
    fontSize: 4.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 5
  static TextStyle get montserratRegular5 => TextStyle(
    fontSize: 5.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium5 => TextStyle(
    fontSize: 5.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold5 => TextStyle(
    fontSize: 5.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold5 => TextStyle(
    fontSize: 5.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 6
  static TextStyle get montserratRegular6 => TextStyle(
    fontSize: 6.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium6 => TextStyle(
    fontSize: 6.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold6 => TextStyle(
    fontSize: 6.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold6 => TextStyle(
    fontSize: 6.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 7
  static TextStyle get montserratRegular7 => TextStyle(
    fontSize: 7.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium7 => TextStyle(
    fontSize: 7.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold7 => TextStyle(
    fontSize: 7.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold7 => TextStyle(
    fontSize: 7.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 8
  static TextStyle get montserratRegular8 => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium8 => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold8 => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold8 => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 9
  static TextStyle get montserratRegular9 => TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium9 => TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold9 => TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold9 => TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 10
  static TextStyle get montserratRegular10 => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium10 => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold10 => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold10 => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 11
  static TextStyle get montserratRegular11 => TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium11 => TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold11 => TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold11 => TextStyle(
    fontSize: 11.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 12
  static TextStyle get montserratRegular12 => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium12 => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold12 => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold12 => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 13
  static TextStyle get montserratRegular13 => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium13 => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold13 => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold13 => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 14
  static TextStyle get montserratRegular14 => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium14 => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold14 => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold14 => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 15
  static TextStyle get montserratRegular15 => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium15 => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold15 => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold15 => TextStyle(
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 16
  static TextStyle get montserratRegular16 => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium16 => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold16 => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold16 => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 17
  static TextStyle get montserratRegular17 => TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium17 => TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold17 => TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold17 => TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 18
  static TextStyle get montserratRegular18 => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium18 => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold18 => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold18 => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 19
  static TextStyle get montserratRegular19 => TextStyle(
    fontSize: 19.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium19 => TextStyle(
    fontSize: 19.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold19 => TextStyle(
    fontSize: 19.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold19 => TextStyle(
    fontSize: 19.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 20
  static TextStyle get montserratRegular20 => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium20 => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold20 => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold20 => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 21
  static TextStyle get montserratRegular21 => TextStyle(
    fontSize: 21.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium21 => TextStyle(
    fontSize: 21.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold21 => TextStyle(
    fontSize: 21.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold21 => TextStyle(
    fontSize: 21.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 22
  static TextStyle get montserratRegular22 => TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium22 => TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold22 => TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold22 => TextStyle(
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 23
  static TextStyle get montserratRegular23 => TextStyle(
    fontSize: 23.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium23 => TextStyle(
    fontSize: 23.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold23 => TextStyle(
    fontSize: 23.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold23 => TextStyle(
    fontSize: 23.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 24
  static TextStyle get montserratRegular24 => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium24 => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold24 => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold24 => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 25
  static TextStyle get montserratRegular25 => TextStyle(
    fontSize: 25.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium25 => TextStyle(
    fontSize: 25.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold25 => TextStyle(
    fontSize: 25.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold25 => TextStyle(
    fontSize: 25.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 26
  static TextStyle get montserratRegular26 => TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium26 => TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold26 => TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold26 => TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 27
  static TextStyle get montserratRegular27 => TextStyle(
    fontSize: 27.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium27 => TextStyle(
    fontSize: 27.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold27 => TextStyle(
    fontSize: 27.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold27 => TextStyle(
    fontSize: 27.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 28
  static TextStyle get montserratRegular28 => TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium28 => TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold28 => TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold28 => TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 29
  static TextStyle get montserratRegular29 => TextStyle(
    fontSize: 29.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium29 => TextStyle(
    fontSize: 29.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold29 => TextStyle(
    fontSize: 29.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold29 => TextStyle(
    fontSize: 29.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 30
  static TextStyle get montserratRegular30 => TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium30 => TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold30 => TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold30 => TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 31
  static TextStyle get montserratRegular31 => TextStyle(
    fontSize: 31.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium31 => TextStyle(
    fontSize: 31.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold31 => TextStyle(
    fontSize: 31.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold31 => TextStyle(
    fontSize: 31.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 32
  static TextStyle get montserratRegular32 => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium32 => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold32 => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold32 => TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 33
  static TextStyle get montserratRegular33 => TextStyle(
    fontSize: 33.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium33 => TextStyle(
    fontSize: 33.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold33 => TextStyle(
    fontSize: 33.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold33 => TextStyle(
    fontSize: 33.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 34
  static TextStyle get montserratRegular34 => TextStyle(
    fontSize: 34.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium34 => TextStyle(
    fontSize: 34.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold34 => TextStyle(
    fontSize: 34.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold34 => TextStyle(
    fontSize: 34.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 35
  static TextStyle get montserratRegular35 => TextStyle(
    fontSize: 35.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium35 => TextStyle(
    fontSize: 35.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold35 => TextStyle(
    fontSize: 35.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold35 => TextStyle(
    fontSize: 35.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 36
  static TextStyle get montserratRegular36 => TextStyle(
    fontSize: 36.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium36 => TextStyle(
    fontSize: 36.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold36 => TextStyle(
    fontSize: 36.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold36 => TextStyle(
    fontSize: 36.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 37
  static TextStyle get montserratRegular37 => TextStyle(
    fontSize: 37.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium37 => TextStyle(
    fontSize: 37.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold37 => TextStyle(
    fontSize: 37.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold37 => TextStyle(
    fontSize: 37.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 38
  static TextStyle get montserratRegular38 => TextStyle(
    fontSize: 38.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium38 => TextStyle(
    fontSize: 38.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold38 => TextStyle(
    fontSize: 38.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold38 => TextStyle(
    fontSize: 38.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 39
  static TextStyle get montserratRegular39 => TextStyle(
    fontSize: 39.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium39 => TextStyle(
    fontSize: 39.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold39 => TextStyle(
    fontSize: 39.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold39 => TextStyle(
    fontSize: 39.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );

  //* Text 40
  static TextStyle get montserratRegular40 => TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratMedium40 => TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratSemiBold40 => TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: textColor,
  );

  static TextStyle get montserratBold40 => TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: textColor,
  );
}
