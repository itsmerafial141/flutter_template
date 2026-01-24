import "package:firebase_analytics/firebase_analytics.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/services.dart";
import "package:flutter_template/configs/config.dart";
import "package:flutter_template/configs/themes/theme_manager.dart";
import "package:flutter_template/plugins/api/api_config.dart";
import "package:flutter_template/plugins/api/api_security.dart";
import "package:flutter_template/shared/helpers/system_ui_helper.dart";
import "package:flutter_template/shared/services/api_service.dart";
import "package:flutter_template/shared/services/connectivity_service.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:flutter_template/shared/services/dialog_service.dart";
import "package:flutter_template/shared/services/flavor_servce.dart";
import "package:flutter_template/shared/services/hive_service.dart";
import "package:flutter_template/shared/services/notification_service.dart";
import "package:flutter_template/shared/services/snackbar_service.dart";
import "package:get/get.dart";

class AppService extends GetxService {
  static bool get isRegistered => Get.isRegistered<AppService>();
  static AppService get find => Get.find<AppService>();

  Future<AppService> init() async {
    await Future.wait([
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]),
      SystemUiHelper.setupEdgeToEdge(),
      Config.initialize(),
    ]);

    await Get.putAsync<FlavorService>(() async {
      final s = FlavorService();
      return s.init();
    });
    // Initialize services that don't depend on Firebase or Hive
    await Future.wait([
      Get.putAsync<ConnectivityService>(() async {
        final s = ConnectivityService();
        return s.init();
      }),
      Get.putAsync<HiveService>(() async {
        final s = HiveService();
        return s.init();
      }),
      Get.putAsync<ApiService>(() async {
        final s = ApiService();
        return s.init(
          config: ApiConfig(
            security: ApiSecurity(
              PRIVATE_KEY: FlavorService.find.value.privateKey,
              PUBLIC_KEY: FlavorService.find.value.publicKey,
            ),
          ),
        );
      }),
    ]);

    // Initialize DataService after HiveService (depends on Hive)
    Get.put(DataService(), permanent: true);

    // Initialize ThemeService after DataService (depends on DataService for stored theme)
    await Get.putAsync<ThemeService>(() async {
      final s = ThemeService();
      return s.init();
    });

    // Initialize Firebase (required by Analytics and NotificationService)
    await Firebase.initializeApp(options: FlavorService.find.value.firebaseOptions.currentPlatform);

    // Initialize Firebase-dependent services
    await Future.wait([
      _initializeFirebaseAnalytic(),
      Get.putAsync<NotificationService>(() async {
        final s = NotificationService();
        return s.init();
      }),
    ]);

    // Initialize remaining services
    Get.put(DialogService(), permanent: true);
    Get.put(SnackbarService(), permanent: true);

    return this;
  }
}

Future<void> _initializeFirebaseAnalytic() async {
  // Initialize Firebase Analytics
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  // Set analytics collection enabled based on flavor
  await analytics.setAnalyticsCollectionEnabled(
    FlavorService.find.value.isProduction || FlavorService.find.value.isStaging,
  );

  // Set user properties for debugging
  await analytics.setUserProperty(
    name: "app_flavor",
    value: FlavorService.find.value.name.toLowerCase(),
  );
}
