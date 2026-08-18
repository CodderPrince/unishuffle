import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes.dart';
import 'app/theme_controller.dart';
import 'core/services/analytics_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(ThemeController(), permanent: true);

  // Trigger tracking asynchronously
  AnalyticsService.trackFirstLaunch();

  runApp(const UniShuffleApp());
}

class UniShuffleApp extends StatelessWidget {
  const UniShuffleApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(
          () => GetMaterialApp(
        title: 'UniShuffle',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          primaryColor: const Color(0xFF006B4D),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF006B4D),
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF00E699),
            brightness: Brightness.dark,
          ),
        ),
        themeMode: themeController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        initialRoute: AppPages.initial,
        getPages: AppPages.routes,
      ),
    );
  }
}