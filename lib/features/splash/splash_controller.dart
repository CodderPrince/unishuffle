import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkNavigation();
  }

  void _checkNavigation() async {
    // 2.5-second delay to display the splash animation comfortably
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

    if (isFirstTime) {
      Get.offAllNamed('/onboarding');
    } else {
      Get.offAllNamed('/home');
    }
  }
}