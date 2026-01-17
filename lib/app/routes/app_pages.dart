import "package:dluang/app/modules/splash/bindings/splash_binding.dart";
import "package:dluang/app/modules/splash/views/splash_view.dart";
import "package:get/get.dart";

part "app_routes.dart";

class AppPages {
  AppPages._();

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () => const SplashView(), binding: SplashBinding()),
  ];
}
