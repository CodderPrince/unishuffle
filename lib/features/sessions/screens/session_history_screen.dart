import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../lottery/controllers/lottery_controller.dart';
import '../controllers/session_controller.dart';
import 'result_screen.dart';

class SessionHistoryScreen extends StatelessWidget {
  const SessionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SessionController controller = Get.put(SessionController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Sessions", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.savedSessions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_off_rounded, size: 48, color: Theme.of(context).disabledColor),
                  const SizedBox(height: 8),
                  const Text("No saved sessions found.", style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: controller.savedSessions.length,
            itemBuilder: (context, index) {
              final session = controller.savedSessions[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF00B377).withOpacity(0.12),
                    child: const Icon(Icons.folder_rounded, color: Color(0xFF00B377)),
                  ),
                  title: Text(session.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${session.totalStudents} Students • ${session.groups.length} Groups\n${session.date}"),
                  onTap: () {
                    // Safe retrieval/initialization of LotteryController
                    final LotteryController lotteryController = Get.isRegistered<LotteryController>()
                        ? Get.find<LotteryController>()
                        : Get.put(LotteryController());

                    lotteryController.generatedGroups.assignAll(session.groups);
                    Get.to(() => ResultScreen(sessionTitle: session.title));
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                    onPressed: () => controller.deleteSession(session.id),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}