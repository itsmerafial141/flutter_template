import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:get/get.dart";

class ThemeManager with ChangeNotifier {
  static ThemeManager instance = ThemeManager._();

  ThemeManager._() {
    // Defer storage loading to after Hive initialization (see main.dart)
  }

  ThemeMode _themeMode = ThemeMode.light;
  final bool _initialized = false;
  bool _isAutoTheme = false;

  ThemeMode get themeMode => _themeMode;

  bool get isThemeModeDark => themeMode == ThemeMode.dark;

  bool get isInitialized => _initialized;

  bool get isAutoTheme => _isAutoTheme;

  /// Load theme settings from storage (Hive user box) and apply.
  Future<void> _loadThemeFromStorage() async {
    try {
      final ThemeMode storedMode = DataService.instance.settings.getThemeMode();
      _themeMode = storedMode;
      _isAutoTheme = storedMode == ThemeMode.system;
      log("ThemeManager initialized from storage: ${_themeMode.name}");
      // Do not call Get.changeThemeMode here if before runApp; just set state.
    } catch (e, s) {
      e.printError();
      s.printError();
      _themeMode = ThemeMode.light;
      _isAutoTheme = false;
    }
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      _isAutoTheme = mode == ThemeMode.system;
      log("ThemeManager theme changed to: ${mode.name}, isAutoTheme: $_isAutoTheme");

      // Notify listeners first
      notifyListeners();

      // Then update GetX theme to ensure proper synchronization
      Future.microtask(() {
        Get.changeThemeMode(mode);
        // Ensure all GetX contexts rebuild if any widget cached theme lookups
        Get.forceAppUpdate();
      });

      // Persist via standardized settings storage
      try {
        DataService.instance.settings.setThemeMode(mode);
      } catch (e, s) {
        e.printError();
        s.printError();
      }
    }
  }

  void setDarkMode(bool isDark) {
    setThemeMode(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() {
    _themeMode = isThemeModeDark ? ThemeMode.light : ThemeMode.dark;
    _isAutoTheme = false;
    log("ThemeManager theme toggled to: ${_themeMode.name}");

    // Notify listeners first
    notifyListeners();

    // Then update GetX theme
    Future.microtask(() {
      Get.changeThemeMode(_themeMode);
      Get.forceAppUpdate();
    });
  }

  /// Force reload theme from storage
  Future<void> reloadFromStorage() async {
    await _loadThemeFromStorage();
  }

  /// Get current effective theme mode (resolving system theme)
  ThemeMode getEffectiveThemeMode() {
    if (_themeMode == ThemeMode.system) {
      return Get.isPlatformDarkMode ? ThemeMode.dark : ThemeMode.light;
    }
    return _themeMode;
  }

  /// Check if currently in dark mode (resolving system theme)
  bool get isDarkMode {
    return getEffectiveThemeMode() == ThemeMode.dark;
  }
}
