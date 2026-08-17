import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            CircleAvatar(radius: 40, child: Icon(Icons.person, size: 50)),
            SizedBox(height: 12),
            Text("UniShuffle User", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text("Internship Evaluation Build", style: TextStyle(color: Colors.grey)),
            Divider(height: 40),
            ListTile(
              leading: Icon(Icons.verified),
              title: Text("Version"),
              subtitle: Text("1.0.0"),
            ),
            ListTile(
              leading: Icon(Icons.code),
              title: Text("Framework"),
              subtitle: Text("Flutter (GetX Architecture)"),
            ),
          ],
        ),
      ),
    );
  }
}