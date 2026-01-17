// ignore_for_file: constant_identifier_names

// import "package:farmalite_ecommerce/configs/firebase_options/firebase_options.dart";
// import "package:farmalite_ecommerce/configs/firebase_options/firebase_options_dev.dart";
// import "package:farmalite_ecommerce/configs/firebase_options/firebase_options_staging.dart";
import "package:dluang/configs/config.dart";
import "package:dluang/configs/env/env_dev.dart";
import "package:dluang/configs/env/env_production.dart";
import "package:dluang/configs/env/env_staging.dart";
import "package:dluang/configs/firebase_options/firebase_options.dart";
import "package:dluang/configs/firebase_options/firebase_options_dev.dart";
import "package:dluang/configs/firebase_options/firebase_options_staging.dart";
import "package:flutter/services.dart";

enum Flavor {
  DEV(
    id: "dev",
    name: "Dev",
    tracesSampleRate: 1.0,
    profilesSampleRate: 1.0,
    enableTimeToFullDisplayTracing: true,
  ),
  STAGING(
    id: "staging",
    name: "Staging",
    tracesSampleRate: 1.0,
    profilesSampleRate: 1.0,
    enableTimeToFullDisplayTracing: true,
  ),
  PRODUCTION(
    id: "production",
    name: "Production",
    tracesSampleRate: .2,
    profilesSampleRate: .2,
    enableTimeToFullDisplayTracing: false,
  );

  final String id;
  final String name;
  final double tracesSampleRate;
  final double profilesSampleRate;
  final bool enableTimeToFullDisplayTracing;

  const Flavor({
    required this.id,
    required this.name,
    required this.tracesSampleRate,
    required this.profilesSampleRate,
    required this.enableTimeToFullDisplayTracing,
  });

  bool get isDev => this == Flavor.DEV;
  bool get isStaging => this == Flavor.STAGING;
  bool get isProduction => this == Flavor.PRODUCTION;

  AppFirebaseOptions get firebaseOptions {
    return switch (this) {
      Flavor.DEV => DevFirebaseOptions(),
      Flavor.STAGING => StagingFirebaseOptions(),
      Flavor.PRODUCTION => ProductionFirebaseOptions(),
    };
  }

  String get baseUrl {
    return switch (this) {
      Flavor.DEV => "EnvDev.baseUrl",
      Flavor.STAGING => "EnvStaging.baseUrl",
      Flavor.PRODUCTION => "EnvProduction.baseUrl",
    };
  }

  String get publicKey {
    return switch (this) {
      Flavor.DEV => EnvDev.publicKey,
      Flavor.STAGING => EnvStaging.publicKey,
      Flavor.PRODUCTION => EnvProduction.publicKey,
    };
  }

  String get privateKey {
    return switch (this) {
      Flavor.DEV => EnvDev.privateKey,
      Flavor.STAGING => EnvStaging.privateKey,
      Flavor.PRODUCTION => EnvProduction.privateKey,
    };
  }
}

// ignore: prefer-match-file-name
class Flavors {
  // Private constructor
  Flavors._();

  // Singleton instance
  static final Flavors i = Flavors._();

  Flavor value = Flavor.DEV;

  String get name => value.name;

  static Future<void> initialize() async {
    String? flavor = await FlavorConfig.getFlavor();
    if (flavor != null) i.value = i.getFlavor(flavor);
  }

  Flavor getFlavor(String name) {
    switch (name.toLowerCase()) {
      case "dev":
        return Flavor.DEV;
      case "staging":
        return Flavor.STAGING;
      case "production":
        return Flavor.PRODUCTION;
      default:
        return Flavor.DEV;
    }
  }

  String get title {
    switch (value) {
      case Flavor.DEV:
        return "${Config.name} Dev";
      case Flavor.STAGING:
        return "${Config.name} Staging";
      case Flavor.PRODUCTION:
        return Config.name;
    }
  }
}

sealed class FlavorConfig {
  static const MethodChannel _channel = MethodChannel("flavor.channel");

  static Future<String?> getFlavor() async {
    try {
      final String? flavor = await _channel.invokeMethod<String>("getFlavor");
      return flavor;
    } on PlatformException catch (_) {
      return null;
    }
  }
}
