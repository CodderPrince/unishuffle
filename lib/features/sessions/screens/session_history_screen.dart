import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/session_controller.dart';

class SessionHistoryScreen extends StatelessWidget {
  const SessionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SessionController controller = Get.put(SessionController());

    return Scaffold(
      appBar: AppBar(title: const Text("My Sessions")),
      body: Obx(() {
        if (controller.savedSessions.isEmpty) {
          return const Center(child: Text("No saved sessions found."));
        }

        return ListView.builder(
          itemCount: controller.savedSessions.length,
          itemBuilder: (context, index) {
            final session = controller.savedSessions[index];
            return ListTile(
              leading: const CircleAvatar(child: Icon(Icons.folder)),
              title: Text(session.title),
              subtitle: Text("${session.totalStudents} Students • ${session.groups.length} Groups • ${session.date}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.grey),
                onPressed: () => controller.deleteSession(session.id),
              ),
            );
          },
        );
      }),
    );
  }
}