import "package:flutter/material.dart";
import "package:flutter_template/shared/services/hive_service.dart";
import "package:hive_ce/hive_ce.dart";

/// Abstraction for settings storage to enable testing/mocking.
abstract class ISettingsData {
  bool getNotificationsEnabled();
  Future<void> setNotificationsEnabled(bool value);

  int getProgressReminderMinutes();
  Future<void> setProgressReminderMinutes(int minutes);

  bool getAutoApplyReminderChanges();
  Future<void> setAutoApplyReminderChanges(bool value);

  ThemeMode getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);

  // Locale / language
  String getLanguageCode({String fallback});
  Future<void> setLanguageCode(String code);

  // FCM Token
  String? getFcmToken();
  Future<void> setFcmToken(String token);
}

class SettingsData implements ISettingsData {
  final Box<dynamic> _userBox = HiveService.instance.user;

  static const String _notificationsKey = "settings_notifications_enabled";
  static const String _reminderIntervalKey = "settings_progress_reminder_minutes";
  static const String _autoApplyKey = "settings_auto_apply_reminder_changes";
  static const String _themeKey = "settings_theme";
  static const String _languageKey = "app_language";
  static const String _fcmTokenKey = "fcm_token";

  @override
  bool getNotificationsEnabled() {
    return _userBox.get(_notificationsKey) ?? true;
  }

  @override
  Future<void> setNotificationsEnabled(bool value) async {
    await _userBox.put(_notificationsKey, value);
  }

  @override
  int getProgressReminderMinutes() {
    final value = _userBox.get(_reminderIntervalKey) as int?;
    return (value == null || value <= 0) ? 60 : value;
  }

  @override
  Future<void> setProgressReminderMinutes(int minutes) async {
    await _userBox.put(_reminderIntervalKey, minutes);
  }

  @override
  bool getAutoApplyReminderChanges() {
    return _userBox.get(_autoApplyKey) ?? false;
  }

  @override
  Future<void> setAutoApplyReminderChanges(bool value) async {
    await _userBox.put(_autoApplyKey, value);
  }

  @override
  ThemeMode getThemeMode() {
    final theme = _userBox.get(_themeKey, defaultValue: "light") as String;
    switch (theme) {
      case "light":
        return ThemeMode.light;
      case "dark":
        return ThemeMode.dark;
      case "system":
        return ThemeMode.system;
      default:
        return ThemeMode.light;
    }
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => "light",
      ThemeMode.dark => "dark",
      ThemeMode.system => "system",
    };
    await _userBox.put(_themeKey, value);
  }

  @override
  String getLanguageCode({String fallback = "en"}) {
    final code = _userBox.get(_languageKey) as String?;
    return (code == null || code.isEmpty) ? fallback : code;
  }

  @override
  Future<void> setLanguageCode(String code) async {
    await _userBox.put(_languageKey, code);
  }

  @override
  String? getFcmToken() {
    return _userBox.get(_fcmTokenKey) as String?;
  }

  @override
  Future<void> setFcmToken(String token) async {
    await _userBox.put(_fcmTokenKey, token);
  }
}
