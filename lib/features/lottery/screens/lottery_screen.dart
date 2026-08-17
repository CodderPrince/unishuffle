import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/lottery_controller.dart';
import '../../students/controllers/student_controller.dart';
import '../../topics/controllers/topic_controller.dart';

class LotteryScreen extends StatefulWidget {
  const LotteryScreen({super.key});

  @override
  State<LotteryScreen> createState() => _LotteryScreenState();
}

class _LotteryScreenState extends State<LotteryScreen> {
  final LotteryController lotteryController = Get.find();
  final StudentController studentController = Get.find();
  final TopicController topicController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      lotteryController.generateShuffle(
        studentController.activeStudents,
        topicController.localTopics,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shuffling...")),
      body: Obx(() {
        if (lotteryController.isShuffling.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(strokeWidth: 5),
                SizedBox(height: 20),
                Text(
                  "🎲 Randomizing Students & Topics...",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: const Text("Shuffle Again"),
                    onPressed: () => lotteryController.generateShuffle(
                      studentController.activeStudents,
                      topicController.localTopics,
                    ),
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.check_circle),
                    label: const Text("Done / Results"),
                    onPressed: () => Get.toNamed('/result'),
                  )
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: lotteryController.generatedGroups.length,
                itemBuilder: (context, index) {
                  final group = lotteryController.generatedGroups[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ExpansionTile(
                      title: Text("Group ${group.groupNumber} (${group.members.length} Members)",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("Topic: ${group.topic?.title ?? 'No Topic Assigned'}"),
                      children: group.members
                          .map((m) => ListTile(
                        dense: true,
                        title: Text(m.name),
                        leading: Text(m.id),
                      ))
                          .toList(),
                    ),
                  );
                },
              ),
            )
          ],
        );
      }),
    );
  }
}