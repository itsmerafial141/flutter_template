import "package:flutter_template/configs/env/env_dev.dart";
import "package:flutter_template/configs/env/env_production.dart";
import "package:flutter_template/configs/env/env_staging.dart";
import "package:flutter_template/configs/firebase_options/firebase_options.dart";
import "package:flutter_template/configs/firebase_options/firebase_options_dev.dart";
import "package:flutter_template/configs/firebase_options/firebase_options_staging.dart";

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
      Flavor.DEV => "https://pipo.my.id",
      Flavor.STAGING => "https://pipo.my.id",
      Flavor.PRODUCTION => "https://pipo.my.id",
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
