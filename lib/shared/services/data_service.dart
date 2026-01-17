import "package:flutter_template/shared/data/settings_data.dart";
import "package:flutter_template/shared/services/hive_service.dart";
import "package:get/get.dart";

class DataService extends GetxService {
  static bool get isRegistered => Get.isRegistered<DataService>();
  static DataService get instance {
    if (isRegistered) return Get.find<DataService>();
    return Get.put(DataService());
  }

  late final SettingsData settings;

  @override
  void onInit() {
    super.onInit();
    // Initialize sub-services that depend on HiveService
    settings = SettingsData();
  }

  /// Clears all data from the user's Hive box.
  /// This is intended to be used during a logout process.
  Future<void> logout() async {
    await HiveService.instance.user.clear();
  }
}
