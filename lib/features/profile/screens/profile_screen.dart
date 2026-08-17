import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile", style: TextStyle(fontWeight: FontWeight.bold))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFF00B377),
                child: Icon(Icons.person_rounded, size: 54, color: Colors.white),
              ),
              const SizedBox(height: 12),
              const Text("UniShuffle User", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text("Internship Evaluation Build", style: TextStyle(color: Colors.grey)),
              const Divider(height: 40),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.verified_rounded, color: Color(0xFF00B377)),
                      title: Text("Version"),
                      subtitle: Text("1.0.0"),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.code_rounded, color: Color(0xFF00B377)),
                      title: Text("Framework"),
                      subtitle: Text("Flutter (GetX Architecture)"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}