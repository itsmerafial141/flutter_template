// ignore_for_file: deprecated_member_use

import "dart:async";
import "dart:developer";

import "package:firebase_analytics/firebase_analytics.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_template/configs/config.dart";
import "package:flutter_template/configs/themes/theme_manager.dart";
import "package:flutter_template/my_app.dart";
import "package:flutter_template/plugins/api/api_config.dart";
import "package:flutter_template/plugins/api/api_manager.dart";
import "package:flutter_template/plugins/api/api_security.dart";
import "package:flutter_template/shared/bindings/global_binding.dart";
import "package:flutter_template/shared/enums/flavors.dart";
import "package:flutter_template/shared/helpers/system_ui_helper.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:flutter_template/shared/services/hive_service.dart";
import "package:flutter_template/shared/services/notification_service.dart";
import "package:flutter_template/shared/widgets/app_error_widget.dart";
import "package:get/get.dart";

/// Firebase Messaging background handler (must be top-level function)
@pragma("vm:entry-point")
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: Flavors.i.value.firebaseOptions.currentPlatform);
  log("Background message received: ${message.messageId}", name: "FCM_BACKGROUND");
  // Handle background message here if needed
}

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      _overrideErrorWidgetBuilder();

      // Lock orientation to portrait only
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      await SystemUiHelper.setupEdgeToEdge();
      await Flavors.initialize();
      await Config.initialize();
      _appRunner();
    },
    (e, s) {
      log(e.toString(), name: "MAIN ERROR");
      log(s.toString(), name: "MAIN STACK TRACE");
    },
  );
}

FutureOr<void> _appRunner() async {
  await HiveService.instance.initialize();
  Get.put(GlobalBinding(), permanent: true);
  await ApiManager.initialize(
    config: ApiConfig(
      security: ApiSecurity(
        PRIVATE_KEY: Flavors.i.value.privateKey,
        PUBLIC_KEY: Flavors.i.value.publicKey,
      ),
    ),
  );
  await Firebase.initializeApp(options: Flavors.i.value.firebaseOptions.currentPlatform);
  await ThemeManager.instance.reloadFromStorage();
  await _initializeFirebaseAnalytic();

  // Initialize NotificationService (permission handled later in Splash)
  await NotificationService.instance.initialize();

  // Handle if app was launched by tapping a notification
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    NotificationService.instance.handleMessageOpenedApp(initialMessage);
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

// ignore: unused_element
Future<FirebaseApp> _initializeFirebase() =>
    Firebase.initializeApp(options: Flavors.i.value.firebaseOptions.currentPlatform);

// ignore: unused_element
Future<void> _initializeFirebaseAnalytic() async {
  // Initialize Firebase Analytics
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  // Set analytics collection enabled based on flavor
  await analytics.setAnalyticsCollectionEnabled(
    Flavors.i.value.isProduction || Flavors.i.value.isStaging,
  );

  // Set user properties for debugging
  await analytics.setUserProperty(name: "app_flavor", value: Flavors.i.value.name.toLowerCase());
}

void _overrideErrorWidgetBuilder() {
  ErrorWidget.builder = (FlutterErrorDetails details) => AppErrorView(details: details);
}
