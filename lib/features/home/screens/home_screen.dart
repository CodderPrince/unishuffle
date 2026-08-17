import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/theme_controller.dart';
import '../widgets/home_menu_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.isRegistered<ThemeController>()
        ? Get.find<ThemeController>()
        : Get.put(ThemeController(), permanent: true);

    return Scaffold(
      appBar: AppBar(
        title: const Text('UniShuffle', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              themeController.isDarkMode.value
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            tooltip: 'Toggle Theme',
            onPressed: () => themeController.toggleTheme(),
          )),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Text(
                "Smart Group & Assignment Randomizer",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),
              HomeMenuCard(
                title: "New Shuffle",
                subtitle: "Create groups & assign topics",
                icon: Icons.casino_rounded,
                color: const Color(0xFF00B377),
                onTap: () => Get.toNamed('/students'),
              ),
              const SizedBox(height: 16),
              HomeMenuCard(
                title: "My Sessions",
                subtitle: "View saved shuffle history",
                icon: Icons.folder_special_rounded,
                color: Colors.indigoAccent,
                onTap: () => Get.toNamed('/sessions'),
              ),
              const SizedBox(height: 16),
              HomeMenuCard(
                title: "Topic Library",
                subtitle: "Browse online topics from REST API",
                icon: Icons.language_rounded,
                color: Colors.amber.shade700,
                onTap: () => Get.toNamed('/topic-library'),
              ),
              const SizedBox(height: 16),
              HomeMenuCard(
                title: "Profile",
                subtitle: "User details & app stats",
                icon: Icons.person_rounded,
                color: Colors.deepOrangeAccent,
                onTap: () => Get.toNamed('/profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}