import "dart:developer";
import "dart:io";

import "package:flutter/foundation.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";

/// Thin wrapper around FlutterLocalNotificationsPlugin to centralize
class LocalNotificationsService {
  LocalNotificationsService._internal();
  static final LocalNotificationsService instance = LocalNotificationsService._internal();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  FlutterLocalNotificationsPlugin get plugin => _plugin;

  static const AndroidNotificationChannel defaultChannel = AndroidNotificationChannel(
    "high_importance_channel",
    "High Importance Notifications",
    description: "Used for important notifications.",
    importance: Importance.high,
  );

  bool _initialized = false;

  Future<void> initialize({
    required void Function(NotificationResponse) onDidReceiveNotificationResponse,
  }) async {
    if (_initialized) return;

    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings(
      "ic_notification",
    );
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: false,
    );
    final initSettings = const InitializationSettings(android: androidSettings, iOS: iosSettings);

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );

    if (!kIsWeb && Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(defaultChannel);
    }
    _initialized = true;
  }

  Future<void> requestAndroidPermissions() async {
    if (!Platform.isAndroid) return;
    final android = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
  }

  Future<void> createChannel(AndroidNotificationChannel channel) async {
    if (!Platform.isAndroid) return;
    final android = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(channel);
  }

  Future<void> show({
    required int id,
    required String title,
    required String body,
    required NotificationDetails details,
    String? payload,
  }) async {
    if (title == "Notification") return;
    await _plugin.show(id, title, body, details, payload: payload);
  }

  // Utilities for loading images to use in notifications
  Future<String?> downloadToTemp(String url) async {
    HttpClient? client;
    try {
      final uri = Uri.parse(url);
      if (!(uri.isScheme("http") || uri.isScheme("https"))) return null;
      client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
      final req = await client.getUrl(uri);
      final res = await req.close().timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) return null;
      final bytes = await consolidateHttpClientResponseBytes(res);
      final dir = _tempDir();
      final file = File("${dir.path}/notif_${DateTime.now().millisecondsSinceEpoch}.img");
      await file.writeAsBytes(bytes);
      return file.path;
    } catch (e) {
      log("LocalNotificationsService.downloadToTemp error: $e", name: "NOTIFICATION");
      return null;
    } finally {
      try {
        client?.close(force: true);
      } catch (_) {}
    }
  }

  Directory _tempDir() {
    return Directory.systemTemp.createTempSync("notif");
  }
}
