import "package:dluang/shared/bindings/app_binding.dart";
import "package:dluang/shared/services/connectivity_service.dart";
import "package:dluang/shared/services/data_service.dart";
import "package:dluang/shared/services/dialog_service.dart";
import "package:dluang/shared/services/hive_service.dart";
import "package:dluang/shared/services/snackbar_service.dart";
import "package:get/get.dart";

class GlobalBinding extends AppBindings {
  @override
  void controller() {}

  @override
  void repository() {}

  @override
  void service() async {
    await Get.putAsync(() => HiveService.instance.initialize(), permanent: true);
    Get.put(DataService(), permanent: true);
    Get.put(ConnectivityService(), permanent: true);
    Get.put(DialogService(), permanent: true);
    Get.put(SnackbarService(), permanent: true);
  }
}
