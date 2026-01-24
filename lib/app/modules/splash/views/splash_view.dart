import "package:flutter/material.dart";
import "package:flutter_template/app/modules/splash/controllers/splash_controller.dart";
import "package:get/get.dart";

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("SplashView is working", style: TextStyle(fontSize: 20))),
    );
  }
}
