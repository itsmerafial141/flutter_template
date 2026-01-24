// ignore_for_file: deprecated_member_use

import "dart:async";
import "dart:developer";

import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_template/my_app.dart";
import "package:flutter_template/shared/enums/flavors.dart";
import "package:flutter_template/shared/services/app_service.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:flutter_template/shared/services/flavor_servce.dart";
import "package:flutter_template/shared/services/notification_service.dart";
import "package:flutter_template/shared/widgets/app_error_widget.dart";
import "package:get/get.dart";

/// Firebase Messaging background handler (must be top-level function)
/// Note: This runs in a separate isolate where GetX services are not available
@pragma("vm:entry-point")
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Get flavor from native channel (cannot use FlavorService in background isolate)
  final flavor = await FlavorConfig.getFlavor();
  final flavorEnum = _getFlavorFromString(flavor);
  await Firebase.initializeApp(options: flavorEnum.firebaseOptions.currentPlatform);
  log("Background message received: ${message.messageId}", name: "FCM_BACKGROUND");
  // Handle background message here if needed
}

/// Helper to convert flavor string to enum (for background isolate use)
Flavor _getFlavorFromString(String? name) {
  return switch (name?.toLowerCase()) {
    "dev" => Flavor.DEV,
    "staging" => Flavor.STAGING,
    "production" => Flavor.PRODUCTION,
    _ => Flavor.DEV,
  };
}

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      _overrideErrorWidgetBuilder();

      // Register background message handler before Firebase init
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      await Get.putAsync<AppService>(() async {
        return await AppService().init();
      }, permanent: true);
      _appRunner();
    },
    (e, s) {
      log(e.toString(), name: "MAIN ERROR");
      log(s.toString(), name: "MAIN STACK TRACE");
    },
  );
}

FutureOr<void> _appRunner() async {
  // Handle if app was launched by tapping a notification
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    NotificationService.find.handleMessageOpenedApp(initialMessage);
  }

  // Determine initial locale from saved settings (fallback en)
  final settings = DataService.instance.settings;
  final String savedLang = settings.getLanguageCode(
    fallback: Get.deviceLocale?.languageCode ?? "en",
  );
  final Locale initialLocale = savedLang == "en" ? const Locale("en", "US") : Locale(savedLang);

  runApp(MyApp(initialLocale: initialLocale));
  // runApp(const SizedBox());
}

void _overrideErrorWidgetBuilder() {
  ErrorWidget.builder = (FlutterErrorDetails details) => AppErrorView(details: details);
}
