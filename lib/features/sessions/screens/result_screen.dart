import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../lottery/controllers/lottery_controller.dart';
import '../../students/controllers/student_controller.dart';
import '../controllers/session_controller.dart';
import '../../../core/widgets/custom_widgets.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LotteryController lotteryController = Get.find();
    final StudentController studentController = Get.find();
    final SessionController sessionController = Get.put(SessionController());

    final sessionNameController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Shuffle Complete")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: lotteryController.generatedGroups.length,
                itemBuilder: (context, index) {
                  final group = lotteryController.generatedGroups[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Group ${group.groupNumber}",
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
                          if (group.topic != null)
                            Text("Topic: ${group.topic!.title}",
                                style: const TextStyle(fontWeight: FontWeight.w600)),
                          const Divider(),
                          Wrap(
                            spacing: 8,
                            children: group.members
                                .map((m) => Chip(label: Text("${m.name} (${m.id})")))
                                .toList(),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            AppButton(
              text: "Save Session",
              icon: Icons.save,
              onPressed: () {
                Get.defaultDialog(
                  title: "Save Session",
                  content: TextField(
                    controller: sessionNameController,
                    decoration: const InputDecoration(hintText: "Enter Session Name (e.g. CSE 401)"),
                  ),
                  onConfirm: () {
                    sessionController.saveSession(
                      sessionNameController.text,
                      lotteryController.generatedGroups,
                      studentController.activeStudents.length,
                    );
                    Get.back();
                    Get.offAllNamed('/home');
                    Get.snackbar("Saved", "Session saved successfully!");
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}