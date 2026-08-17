import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'no_internet_screen.dart';

class ConnectivityController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  bool _isNoInternetScreenOpen = false;

  @override
  void onInit() {
    super.onInit();
    // ইন্টারনেট কানেকশন লাইভ লিসেনিং শুরু
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    // যদি লিস্টের কোনো একটিতেও ইন্টারনেট অ্যাক্টিভ থাকে (WiFi, Mobile Data, etc.)
    if (results.contains(ConnectivityResult.mobile) ||
        results.contains(ConnectivityResult.wifi) ||
        results.contains(ConnectivityResult.ethernet)) {

      // ইন্টারনেট ফিরে আসলে এবং স্ক্রিনটি ওপেন থাকলে আগের পেজে ব্যাক করবে
      if (_isNoInternetScreenOpen) {
        _isNoInternetScreenOpen = false;
        if (Get.isDialogOpen ?? false) Get.back(); // ডায়ালগ থাকলে ক্লোজ করবে
        Get.back(); // নো-ইন্টারনেট পেজ থেকে আগের পেজে ব্যাক করবে

        Get.rawSnackbar(
          message: "Internet Connection Restored!",
          backgroundColor: Colors.green.shade700,
          duration: const Duration(seconds: 3),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } else {
      // ইন্টারনেট কেটে গেলে
      if (!_isNoInternetScreenOpen) {
        _isNoInternetScreenOpen = true;

        // তাৎক্ষণিক অ্যালার্ট ডায়ালগ প্রদর্শন
        _showNoInternetDialog();

        // ডায়ালগের ৩ সেকেন্ড পর ফুল নো-ইন্টারনেট স্ক্রিনে রিডাইরেক্ট
        Future.delayed(const Duration(seconds: 3), () {
          if (_isNoInternetScreenOpen) {
            Get.to(() => const NoInternetScreen(), transition: Transition.fade);
          }
        });
      }
    }
  }

  void _showNoInternetDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF14211D),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.wifi_off_rounded, color: Colors.redAccent),
            SizedBox(width: 10),
            Text("Connection Lost", style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
        content: const Text(
          "Please check your internet connection. Redirecting to offline mode shortly...",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("OK", style: TextStyle(color: Color(0xFF00FFB2))),
          )
        ],
      ),
      barrierDismissible: false,
    );
  }
}