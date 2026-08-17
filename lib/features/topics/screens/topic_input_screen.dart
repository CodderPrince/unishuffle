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

    void addTopic() {
      final input = textController.text.trim();
      if (input.isEmpty) {
        Get.snackbar(
          "Validation Error",
          "Please write something to add a topic title",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orangeAccent,
          colorText: Colors.white,
        );
        return;
      }
      controller.addLocalTopic(input);
      textController.clear();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment Topics", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textController,
                      decoration: InputDecoration(
                        labelText: "Topic Title",
                        hintText: "e.g. AI in Healthcare",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      onSubmitted: (_) => addTopic(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF00B377),
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: const Icon(Icons.add, size: 24, color: Colors.white),
                    onPressed: addTopic,
                  )
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  side: const BorderSide(color: Color(0xFF00B377)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Get.toNamed('/topic-library'),
                icon: const Icon(Icons.language_rounded, color: Color(0xFF00B377)),
                label: const Text(
                  "Browse Online Topic Library (REST API)",
                  style: TextStyle(color: Color(0xFF00B377), fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 24),
              Expanded(
                child: Obx(() {
                  if (controller.localTopics.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.topic_outlined, size: 48, color: Theme.of(context).disabledColor),
                          const SizedBox(height: 8),
                          const Text("No topics added yet.", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.localTopics.length,
                    itemBuilder: (context, index) {
                      final item = controller.localTopics[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: Theme.of(context).dividerColor.withOpacity(0.08),
                          ),
                        ),
                        child: ListTile(
                          title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                            onPressed: () => controller.removeTopic(item.id),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              const SizedBox(height: 8),
              AppButton(
                text: "Next: Configure Groups",
                icon: Icons.arrow_forward_rounded,
                onPressed: () {
                  if (controller.localTopics.isEmpty) {
                    Get.snackbar(
                      "Topic Required",
                      "At least one topic title is needed to continue.",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                    );
                  } else {
                    Get.toNamed('/group-config');
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}