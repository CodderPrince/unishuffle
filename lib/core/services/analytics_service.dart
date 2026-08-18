import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_info_plus/device_info_plus.dart';

class AnalyticsService {
  static const String _scriptUrl =
      'https://script.google.com/macros/s/AKfycbzphHHCVrnmK4UvMp8xDrl2cSNRAiNr-O2Xit4lLJMqCBkeMR_QD96uyrfp1UhQjT5j/exec';

  static Future<void> trackFirstLaunch() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Native mobile apps track once on first launch; web apps track visits/sessions
      if (!kIsWeb) {
        final isFirstLaunch = prefs.getBool('is_first_launch') ?? true;
        if (!isFirstLaunch) return;

        // Mark as launched immediately to avoid duplicate triggers during reloads
        await prefs.setBool('is_first_launch', false);
      }

      String brand = "Unknown";
      String model = "Unknown";
      String os = "Unknown";
      String platform = kIsWeb ? "Web Browser" : "Android App";

      final deviceInfo = DeviceInfoPlugin();

      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        brand = webInfo.vendor?.isNotEmpty == true ? webInfo.vendor! : "Browser";
        model = webInfo.browserName.name;
        os = webInfo.platform ?? "Web OS";
      } else {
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

      // Disable automatic redirects to prevent Google Apps Script 302 loop errors
      final client = http.Client();
      final request = http.Request('GET', url)..followRedirects = false;

      await client.send(request);
      client.close();
    } catch (e) {
      debugPrint("Analytics error: $e");
    }
  }
}