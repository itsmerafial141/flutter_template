import "package:flutter/services.dart";
import "package:flutter_template/configs/config.dart";
import "package:flutter_template/shared/enums/flavors.dart";
import "package:get/get.dart";

class FlavorService extends GetxService {
  static bool get isRegistered => Get.isRegistered<FlavorService>();
  static FlavorService get find => Get.find<FlavorService>();

  Flavor value = Flavor.DEV;

  String get name => value.name;

  Future<FlavorService> init() async {
    String? flavor = await FlavorConfig.getFlavor();
    if (flavor != null) value = getFlavor(flavor);
    return this;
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
