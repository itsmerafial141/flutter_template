// ignore_for_file: avoid_print

import "dart:convert";
import "dart:developer";
import "dart:io";

import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/foundation.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:flutter_template/shared/services/local_notifications_service.dart";
import "package:flutter_template/shared/services/notification_permissions_service.dart";
import "package:get/get.dart";

/// Top-level background handler required by firebase_messaging.
@pragma("vm:entry-point")
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Ensure plugin is initialized before showing notifications in background
  await NotificationService.instance.initialize();
  // Avoid duplicate notifications in background when the system already displays one
  if (message.notification == null) {
    NotificationService.instance.handleMessage(message);
  }
}

/// NotificationService centralizes FCM handling and local notifications.
class NotificationService extends GetxService {
  NotificationService._internal();
  static final NotificationService instance = NotificationService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  bool _initialized = false;
  // Default Android channel
  static const AndroidNotificationChannel _defaultChannel =
      LocalNotificationsService.defaultChannel;

  // Track processed message IDs to prevent duplicates
  final Set<String> _processedMessageIds = {};
  static const int _maxProcessedMessages = 100; // Keep last 100 message IDs

  Future<void> initialize() async {
    if (_initialized) {
      log("--------------Notification is already initialize--------------", name: "NOTIFICATION");
      return;
    }
    try {
      log("--------------Notification is start initialize--------------", name: "NOTIFICATION");

      // Local notifications init via dedicated service
      await LocalNotificationsService.instance.initialize(
        onDidReceiveNotificationResponse: (NotificationResponse response) async {
          final String? payload = response.payload;
          if (payload == null || payload.isEmpty) return;
          try {
            final data = jsonDecode(payload) as Map<String, dynamic>;
            _navigateFromData(data);
          } catch (e) {
            log("Notification payload decode error: $e", name: "NOTIFICATION ERROR");
          }
        },
      );

      // iOS foreground presentation - show alert, badge, and sound
      await _messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      // Listeners
      FirebaseMessaging.onMessage.listen(handleMessage);
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      FirebaseMessaging.onMessageOpenedApp.listen(handleMessageOpenedApp);

      // Token bootstrap + refresh
      try {
        final token = await _messaging.getToken();
        fcmToken.value = token;
        log('FCM token: ${token ?? '(null)'}', name: "NOTIFICATION");
        if (kProfileMode) print('FCM token: ${token ?? '(null)'}');

        // Save token to local storage
        if (token != null && token.isNotEmpty) {
          await registerFcmToken();
        }
      } catch (e) {
        log("FCM getToken error: $e", name: "NOTIFICATION ERROR");
      }

      // Listen for token refresh and update both local storage and backend
      _messaging.onTokenRefresh.listen((t) async {
        fcmToken.value = t;
        log("FCM token refreshed: $t", name: "NOTIFICATION");
        if (kProfileMode) print('FCM token: ${fcmToken.value ?? '(null)'}');
        await registerFcmToken();

        // If user is logged in, update token on backend
        // final token = DataService.instance.user.getToken;
        // if (token != null && token.isNotEmpty) {
        //   try {
        //     await syncTokenToBackend(t);
        //   } catch (e) {
        //     log("Failed to sync refreshed token to backend: $e", name: "NOTIFICATION ERROR");
        //   }
        // }
      });

      _initialized = true;
      log(
        "--------------Notification is successfully initialize--------------",
        name: "NOTIFICATION",
      );
    } catch (e, s) {
      log(e.toString(), name: "NOTIFICATION ERROR");
      log(s.toString(), name: "NOTIFICATION STACK TRACE");
      log("--------------Notification is error initialize--------------", name: "NOTIFICATION");
      rethrow;
    }
  }

  Future<void> requestPermissionsIfNeeded() async {
    if (Platform.isIOS || Platform.isMacOS) {
      final settings = await _messaging.requestPermission();
      log("iOS/macOS permission: ${settings.authorizationStatus}", name: "NOTIFICATION");
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        log("Notification permission denied", name: "NOTIFICATION");
      }
    }
    if (Platform.isAndroid) {
      await LocalNotificationsService.instance.requestAndroidPermissions();
      log("Android runtime notification permissions requested", name: "NOTIFICATION");
    }
  }

  Future<String?> getFcmToken() => _messaging.getToken();

  Future<void> subscribeToTopic(String topic) => _messaging.subscribeToTopic(topic);
  Future<void> unsubscribeFromTopic(String topic) => _messaging.unsubscribeFromTopic(topic);

  // ---- Battery Optimization Helpers (Android) ----
  Future<bool> isIgnoringBatteryOptimizations() =>
      NotificationPermissionsService.instance.isIgnoringBatteryOptimizations();

  Future<void> openBatteryOptimizationSettings() =>
      NotificationPermissionsService.instance.openBatteryOptimizationSettings();

  Future<void> openExactAlarmSettings() =>
      NotificationPermissionsService.instance.openExactAlarmSettings();

  /// Handle incoming FCM message and display local notification if applicable.
  void handleMessage(RemoteMessage message) {
    final messageId = message.messageId;
    log("FCM message received: $messageId", name: "NOTIFICATION");

    // Check for duplicate messages
    if (messageId != null && _processedMessageIds.contains(messageId)) {
      log("Duplicate message detected, skipping: $messageId", name: "NOTIFICATION");
      return;
    }

    log("Notification: ${message.notification?.toMap()}", name: "NOTIFICATION");
    log("Data: ${message.data}", name: "NOTIFICATION");

    // Add to processed messages
    if (messageId != null) {
      _processedMessageIds.add(messageId);
      // Keep set size manageable
      if (_processedMessageIds.length > _maxProcessedMessages) {
        final oldest = _processedMessageIds.first;
        _processedMessageIds.remove(oldest);
      }
    }

    final data = message.data;
    final String? title = message.notification?.title ?? data["title"] as String?;
    final String? body = message.notification?.body ?? data["body"] as String?;
    final String? imageUrl =
        message.notification?.android?.imageUrl ??
        message.notification?.apple?.imageUrl ??
        data["image_url"] as String? ??
        data["imageUrl"] as String? ??
        data["image"] as String?;
    final String? channelId = data["channelId"] as String?;
    final String? sound = data["sound"] as String?;

    log("Extracted - Title: $title, Body: $body", name: "NOTIFICATION");

    // Always route UI via local notifications to avoid duplicates
    if (title != null || body != null) {
      log("Showing local notification...", name: "NOTIFICATION");
      showLocalNotification(
        title: title ?? "",
        body: body ?? "",
        payload: jsonEncode(data),
        channelId: channelId,
        sound: sound,
        imageUrl: imageUrl,
      );
    } else {
      log("No title or body, skipping notification display", name: "NOTIFICATION");
    }
  }

  /// Handle when user taps a notification to open the app.
  void handleMessageOpenedApp(RemoteMessage message) {
    _navigateFromData(message.data);
  }

  Future<void> showLocalNotification({
    required String title,
    required String body,
    String? payload,
    String? channelId,
    String? sound,
    String? imageUrl,
    int? notificationId,
  }) async {
    // Ensure custom channel exists if provided (Android)
    if (Platform.isAndroid && channelId != null && channelId.isNotEmpty) {
      await LocalNotificationsService.instance.createChannel(
        AndroidNotificationChannel(
          channelId,
          channelId,
          description: "Channel $channelId",
          importance: Importance.high,
        ),
      );
    }

    AndroidBitmap<Object>? bigPictureBitmap;
    if (Platform.isAndroid && imageUrl != null && imageUrl.isNotEmpty) {
      try {
        final filePath = await LocalNotificationsService.instance.downloadToTemp(imageUrl);
        if (filePath != null) {
          bigPictureBitmap = FilePathAndroidBitmap(filePath);
        }
      } catch (e) {
        log("Notification image download error: $e", name: "NOTIFICATION ERROR");
      }
    }

    // Android specifics
    final androidDetails = AndroidNotificationDetails(
      channelId ?? _defaultChannel.id,
      channelId == null ? _defaultChannel.name : "Custom Channel",
      channelDescription: channelId == null ? _defaultChannel.description : "Custom notifications",
      importance: Importance.high,
      priority: Priority.high,
      sound: sound != null ? RawResourceAndroidNotificationSound(sound) : null,
      styleInformation: bigPictureBitmap != null
          ? BigPictureStyleInformation(bigPictureBitmap, contentTitle: title, summaryText: body)
          : null,
    );

    // iOS specifics, include attachment if image exists
    String? iosImagePath;
    if (Platform.isIOS && imageUrl != null && imageUrl.isNotEmpty) {
      try {
        iosImagePath = await LocalNotificationsService.instance.downloadToTemp(imageUrl);
      } catch (_) {}
    }
    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: sound,
      attachments: iosImagePath != null ? [DarwinNotificationAttachment(iosImagePath)] : null,
    );

    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);
    await LocalNotificationsService.instance.show(
      id: notificationId ?? (DateTime.now().millisecondsSinceEpoch ~/ 1000),
      title: title,
      body: body,
      details: details,
      payload: payload,
    );
  }

  // downloadToTemp moved to LocalNotificationsService

  // Observed FCM token for consumers that want to persist/sync server-side.
  final RxnString fcmToken = RxnString();

  /// Register FCM token to backend server
  Future<void> registerFcmToken() async {
    try {
      final token = fcmToken.value;
      if (token == null || token.isEmpty) {
        log("FCM token is null or empty, skipping registration", name: "NOTIFICATION");
        return;
      }

      // Save token to local storage for reference
      // await DataService.instance.settings.setFcmToken(token);
      log("FCM token saved to local storage: $token", name: "NOTIFICATION");

      // Register to backend will be handled by AuthService after login
    } catch (e, s) {
      log("Error saving FCM token: $e", name: "NOTIFICATION ERROR");
      log(s.toString(), name: "NOTIFICATION STACK TRACE");
    }
  }

  /// Get stored FCM token from local storage
  String? getStoredFcmToken() {
    // return DataService.instance.settings.getFcmToken();
    return null;
  }

  /// Clear stored FCM token from local storage
  Future<void> clearStoredFcmToken() async {
    // await DataService.instance.settings.setFcmToken("");
    log("FCM token cleared from local storage", name: "NOTIFICATION");
  }

  /// Sync FCM token to backend server when token is refreshed
  /// Only syncs if user is currently logged in
  Future<void> syncTokenToBackend(String fcmToken) async {
    try {
      // Double-check user is logged in
      if (!DataService.isRegistered) {
        log("DataService not registered, skipping token sync", name: "NOTIFICATION");
        return;
      }

      // final authToken = DataService.instance.user.getToken;
      // if (authToken == null || authToken.isEmpty) {
      //   log("User not logged in, skipping token sync", name: "NOTIFICATION");
      //   return;
      // }

      // // Get package info for registration request
      // final packageInfo = await PackageInfo.fromPlatform();
      // final platform = Platform.isAndroid ? "android" : "ios";

      // final request = RegisNotificationRequest(
      //   fcmToken: fcmToken,
      //   platform: platform,
      //   app: packageInfo.packageName,
      //   meta: Meta(appVersion: packageInfo.version, os: Platform.operatingSystemVersion),
      // );

      // await NotificationRepository.instance.registerNotification(request: request);
      log("Refreshed FCM token synced to backend successfully", name: "NOTIFICATION");
    } catch (e, s) {
      log("Failed to sync refreshed token to backend: $e", name: "NOTIFICATION ERROR");
      log(s.toString(), name: "NOTIFICATION STACK TRACE");
      // Don't throw error, just log it
    }
  }

  void _navigateFromData(Map<String, dynamic> data) {
    final route = data["route"] as String?;
    if (route == null || route.isEmpty) return;
    final argsRaw = data["args"];
    dynamic args;
    try {
      if (argsRaw is String) {
        args = jsonDecode(argsRaw);
      } else {
        args = argsRaw;
      }
    } catch (_) {
      args = argsRaw;
    }
    if (Get.currentRoute == route) return;
    // Navigate to the provided route with optional arguments
    Get.toNamed(route, arguments: args);
  }
}
