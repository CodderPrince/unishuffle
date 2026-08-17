// lib/app/theme_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  // Set default to true for dark mode
  var isDarkMode = true.obs;
  late SharedPreferences _prefs;

  Future<void> initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    // Default to true if no preference is saved yet
    isDarkMode.value = _prefs.getBool('isDarkMode') ?? true;
  }

  bool checkFirstTimeOpen() {
    return _prefs.getBool('isFirstTime') ?? true;
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    _prefs.setBool('isDarkMode', isDarkMode.value);

    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}