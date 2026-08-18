import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_info_plus/device_info_plus.dart';

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

class AnalyticsService {
  static const String _scriptUrl =
      'https://script.google.com/macros/s/AKfycbzphHHCVrnmK4UvMp8xDrl2cSNRAiNr-O2Xit4lLJMqCBkeMR_QD96uyrfp1UhQjT5j/exec';

  static Future<void> trackFirstLaunch() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Ensure each browser or installed app is tracked only once
      final isFirstLaunch = prefs.getBool('is_first_launch') ?? true;
      if (!isFirstLaunch) return;

      // Set flag immediately to prevent duplicates on refresh
      await prefs.setBool('is_first_launch', false);

      String brand = "Unknown";
      String model = "Unknown";
      String os = "Unknown";
      String platform = kIsWeb ? "Web Browser" : "Android App";

      final deviceInfo = DeviceInfoPlugin();

      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        model = webInfo.browserName.name;
        os = webInfo.platform ?? "Web OS";

        final ua = webInfo.userAgent?.toLowerCase() ?? '';

        // Detect Brave Browser (Brave exposes navigator.brave.isBrave)
        bool isBrave = false;
        try {
          final nav = html.window.navigator as dynamic;
          if (nav.brave != null) {
            isBrave = await nav.brave.isBrave();
          }
        } catch (_) {}

        if (isBrave) {
          model = "Brave";
        }

        // Check Client Hints for High Entropy values (Device Model & Brands)
        try {
          final nav = html.window.navigator as dynamic;
          if (nav.userAgentData != null) {
            final highEntropy = await nav.userAgentData.getHighEntropyValues(['model']);
            if (highEntropy != null && highEntropy['model'] != null && highEntropy['model'].toString().isNotEmpty) {
              model = "${model} (${highEntropy['model']})";
            }
          }
        } catch (_) {}

        // Inspect User Agent for Phone Brand Fallback
        if (ua.contains('samsung')) {
          brand = "Samsung";
        } else if (ua.contains('xiaomi') ||
            ua.contains('redmi') ||
            ua.contains('poco') ||
            ua.contains('mi ')) {
          brand = "Xiaomi";
        } else if (ua.contains('oppo')) {
          brand = "OPPO";
        } else if (ua.contains('realme')) {
          brand = "Realme";
        } else if (ua.contains('oneplus')) {
          brand = "OnePlus";
        } else if (ua.contains('vivo')) {
          brand = "Vivo";
        } else if (ua.contains('pixel')) {
          brand = "Google";
        } else if (ua.contains('honor')) {
          brand = "Honor";
        } else if (ua.contains('huawei')) {
          brand = "Huawei";
        } else if (ua.contains('nokia') || ua.contains('hmd')) {
          brand = "Nokia";
        } else if (ua.contains('motorola') || ua.contains('moto')) {
          brand = "Motorola";
        } else if (ua.contains('infinix')) {
          brand = "Infinix";
        } else if (ua.contains('tecno')) {
          brand = "Tecno";
        } else if (ua.contains('itel')) {
          brand = "Itel";
        } else if (ua.contains('sony') || ua.contains('xperia')) {
          brand = "Sony";
        } else if (ua.contains('asus') || ua.contains('rog')) {
          brand = "Asus";
        } else if (ua.contains('lenovo')) {
          brand = "Lenovo";
        } else if (ua.contains('zte') || ua.contains('nubia')) {
          brand = "ZTE";
        } else if (ua.contains('lg-') || ua.contains(' lg ')) {
          brand = "LG";
        } else if (ua.contains('nothing')) {
          brand = "Nothing Phone";
        } else if (ua.contains('iphone') || ua.contains('ipad')) {
          brand = "Apple";
        } else {
          brand = webInfo.vendor?.isNotEmpty == true ? webInfo.vendor! : "Browser";
        }
      } else {
        // Native Android Execution
        final androidInfo = await deviceInfo.androidInfo;
        brand = androidInfo.manufacturer;
        model = androidInfo.model;
        os = "Android ${androidInfo.version.release}";
      }

      final url = Uri.parse(
        '$_scriptUrl'
            '?model=${Uri.encodeComponent(model)}'
            '&brand=${Uri.encodeComponent(brand)}'
            '&os=${Uri.encodeComponent(os)}'
            '&platform=${Uri.encodeComponent(platform)}',
      );

      final client = http.Client();
      final request = http.Request('GET', url)..followRedirects = false;

      await client.send(request);
      client.close();
    } catch (e) {
      debugPrint("Analytics error: $e");
    }
  }
}