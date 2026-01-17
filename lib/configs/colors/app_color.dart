import "package:flutter/material.dart";

class AppColor {
  AppColor._();

  // Primary blue color palette from base_color.json
  static const Color _blue50 = Color(0xFFE3F2FD);
  static const Color _blue100 = Color(0xFFBBDEFB);
  static const Color _blue200 = Color(0xFF90CAF9);
  static const Color _blue300 = Color(0xFF64B5F6);
  static const Color _blue400 = Color(0xFF42A5F5);
  static const Color _blue500 = Color(0xFF2196F3);
  static const Color _blue600 = Color(0xFF1E88E5);
  static const Color _blue700 = Color(0xFF1976D2);
  static const Color _blue800 = Color(0xFF1565C0);
  static const Color _blue900 = Color(0xFF0D47A1);

  // Success colors (green variants)
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF81C784);
  static const Color successDark = Color(0xFF388E3C);

  // Warning colors (orange variants)
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color warningDark = Color(0xFFF57C00);

  // Danger colors (red variants)
  static const Color danger = Color(0xFFF44336);
  static const Color dangerLight = Color(0xFFE57373);
  static const Color dangerDark = Color(0xFFD32F2F);

  // Info colors (using blue palette from JSON)
  static const Color info = _blue500;
  static const Color infoLight = _blue300;
  static const Color infoDark = _blue700;

  // Disable colors (grey variants)
  static const Color disable = Color(0xFF9E9E9E);
  static const Color disableLight = Color(0xFFE0E0E0);
  static const Color disableDark = Color(0xFF616161);

  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFBDBDBD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFF000000);

  // Primary colors (using blue palette from JSON)
  static const Color primaryLight = _blue300;
  static const Color primaryDark = _blue700;
  static const Color primaryVariant = _blue600;

  // Additional utility colors from blue palette
  static const Color white = Colors.white;
  // Soft near-black for better UI/UX than pure #000
  static const Color black = Color(0xFF121212);
  static const Color surface = _blue50;
  static const Color surfaceVariant = _blue100;
  static const Color outline = _blue200;
  static const Color shadow = _blue900;

  // Material Design color swatch for primary blue
  static const MaterialColor primary = MaterialColor(0xFF2196F3, <int, Color>{
    50: _blue50,
    100: _blue100,
    200: _blue200,
    300: _blue300,
    400: _blue400,
    500: _blue500,
    600: _blue600,
    700: _blue700,
    800: _blue800,
    900: _blue900,
  });

  // Helper methods to get colors by semantic meaning
  static Color getSuccessColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return successLight;
    if (isDark) return successDark;
    return success;
  }

  static Color getWarningColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return warningLight;
    if (isDark) return warningDark;
    return warning;
  }

  static Color getDangerColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return dangerLight;
    if (isDark) return dangerDark;
    return danger;
  }

  static Color getInfoColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return infoLight;
    if (isDark) return infoDark;
    return info;
  }

  static Color getDisableColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return disableLight;
    if (isDark) return disableDark;
    return disable;
  }

  static Color getPrimaryColor({bool isLight = false, bool isDark = false}) {
    if (isLight) return primaryLight;
    if (isDark) return primaryDark;
    return primary;
  }

  static Color getTextColor({
    bool isPrimary = true,
    bool isSecondary = false,
    bool isTertiary = false,
    bool isDisabled = false,
    bool isOnPrimary = false,
    bool isOnSecondary = false,
  }) {
    if (isOnPrimary) return textOnPrimary;
    if (isOnSecondary) return textOnSecondary;
    if (isDisabled) return textDisabled;
    if (isTertiary) return textTertiary;
    if (isSecondary) return textSecondary;
    return textPrimary;
  }
}
