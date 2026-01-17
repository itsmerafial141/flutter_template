import "package:flutter/services.dart";
import "package:get/get.dart";

/// Handles platform-specific notification-related permissions and settings
/// like exact alarms and battery optimizations.
class NotificationPermissionsService extends GetxService {
  NotificationPermissionsService._internal();
  static final NotificationPermissionsService instance = NotificationPermissionsService._internal();

  static const MethodChannel _alarmChannel = MethodChannel("alarm.channel");
  static const MethodChannel _powerChannel = MethodChannel("power.channel");

  Future<void> openExactAlarmSettings() async {
    if (!GetPlatform.isAndroid) return;
    try {
      await _alarmChannel.invokeMethod("openExactAlarmSettings");
    } catch (_) {}
  }

  Future<bool> isIgnoringBatteryOptimizations() async {
    if (!GetPlatform.isAndroid) return true;
    try {
      final res = await _powerChannel.invokeMethod<bool>("isIgnoringBatteryOptimizations");
      return res ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> openBatteryOptimizationSettings() async {
    if (!GetPlatform.isAndroid) return;
    try {
      await _powerChannel.invokeMethod("openBatteryOptimizationSettings");
    } catch (_) {}
  }
}
