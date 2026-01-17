import "package:flutter/material.dart";
import "package:get/get.dart";

mixin ThemeMixin {
  BuildContext get context => Get.context!;

  ThemeData get theme => Theme.of(context);

  ColorScheme get scheme => theme.colorScheme;
}
