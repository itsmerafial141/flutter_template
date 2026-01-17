import "package:get/get.dart";

abstract class AppBindings extends Bindings {
  @override
  void dependencies() {
    repository();
    service();
    controller();
  }

  void controller();
  void repository();
  void service();
}
