import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  Rx<ThemeMode> selectedTheme = ThemeMode.light.obs;

  lightTheme() {
    selectedTheme.value = ThemeMode.light;
    Get.changeThemeMode(ThemeMode.light);
  }

  darkMode() {
    selectedTheme.value = ThemeMode.dark;
    Get.changeThemeMode(ThemeMode.dark);
  }
}
