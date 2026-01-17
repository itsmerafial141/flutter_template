import "package:flutter_template/shared/bindings/app_binding.dart";
import "package:flutter_template/shared/services/connectivity_service.dart";
import "package:flutter_template/shared/services/data_service.dart";
import "package:flutter_template/shared/services/dialog_service.dart";
import "package:flutter_template/shared/services/snackbar_service.dart";
import "package:get/get.dart";

class GlobalBinding extends AppBindings {
  @override
  void controller() {}

  @override
  void repository() {}

  @override
  void service() async {
    Get.put(DataService(), permanent: true);
    Get.put(ConnectivityService(), permanent: true);
    Get.put(DialogService(), permanent: true);
    Get.put(SnackbarService(), permanent: true);
  }
}
