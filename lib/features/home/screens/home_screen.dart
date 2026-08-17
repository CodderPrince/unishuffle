import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UniShuffle'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "Smart Group & Assignment Randomizer",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildMenuCard(
              context,
              title: "New Shuffle",
              subtitle: "Create groups & assign topics",
              icon: Icons.casino_rounded,
              color: Colors.teal,
              onTap: () => Get.toNamed('/students'),
            ),
            const SizedBox(height: 16),
            _buildMenuCard(
              context,
              title: "My Sessions",
              subtitle: "View saved shuffle history",
              icon: Icons.folder_special_rounded,
              color: Colors.indigo,
              onTap: () => Get.toNamed('/sessions'),
            ),
            const SizedBox(height: 16),
            _buildMenuCard(
              context,
              title: "Topic Library",
              subtitle: "Browse online topics from REST API",
              icon: Icons.language_rounded,
              color: Colors.amber.shade800,
              onTap: () => Get.toNamed('/topic-library'),
            ),
            const SizedBox(height: 16),
            _buildMenuCard(
              context,
              title: "Profile",
              subtitle: "User details & app stats",
              icon: Icons.person_rounded,
              color: Colors.deepOrange,
              onTap: () => Get.toNamed('/profile'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}