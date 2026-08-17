import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/topic_controller.dart';
import '../../../core/widgets/custom_widgets.dart';

class TopicInputScreen extends StatelessWidget {
  const TopicInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TopicController controller = Get.put(TopicController());
    final textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Assignment Topics")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      labelText: "Topic Title",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.add_circle, size: 40, color: Colors.teal),
                  onPressed: () {
                    controller.addLocalTopic(textController.text);
                    textController.clear();
                  },
                )
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Get.toNamed('/topic-library'),
              icon: const Icon(Icons.language),
              label: const Text("Browse Online Topic Library (REST API)"),
            ),
            const Divider(height: 24),
            Expanded(
              child: Obx(() {
                if (controller.localTopics.isEmpty) {
                  return const Center(child: Text("No topics added yet."));
                }
                return ListView.builder(
                  itemCount: controller.localTopics.length,
                  itemBuilder: (context, index) {
                    final item = controller.localTopics[index];
                    return Card(
                      child: ListTile(
                        title: Text(item.title),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => controller.removeTopic(item.id),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            AppButton(
              text: "Next: Configure Groups",
              icon: Icons.arrow_forward,
              onPressed: () => Get.toNamed('/group-config'),
            )
          ],
        ),
      ),
    );
  }
}