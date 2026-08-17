import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/topic_controller.dart';
import '../models/topic_model.dart';

class TopicLibraryScreen extends StatefulWidget {
  const TopicLibraryScreen({super.key});

  @override
  State<TopicLibraryScreen> createState() => _TopicLibraryScreenState();
}

class _TopicLibraryScreenState extends State<TopicLibraryScreen> {
  final TopicController controller = Get.put(TopicController());
  final List<Topic> selected = [];

  @override
  void initState() {
    super.initState();
    controller.fetchOnlineTopics();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Online Topic Library")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text("Fetching topics from REST API..."),
              ],
            ),
          );
        }

        if (controller.isError.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 8),
                Text(controller.errorMessage.value),
                ElevatedButton(
                  onPressed: controller.fetchOnlineTopics,
                  child: const Text("Retry"),
                )
              ],
            ),
          );
        }

        if (controller.apiTopics.isEmpty) {
          return const Center(child: Text("No online topics available."));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.apiTopics.length,
                itemBuilder: (context, index) {
                  final topic = controller.apiTopics[index];
                  final isSelected = selected.contains(topic);

                  return CheckboxListTile(
                    title: Text(topic.title),
                    subtitle: Text("Category: ${topic.category}"),
                    value: isSelected,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          selected.add(topic);
                        } else {
                          selected.remove(topic);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: selected.isEmpty
                    ? null
                    : () {
                  controller.importSelectedFromApi(selected);
                  Get.back();
                  Get.snackbar("Success", "Imported ${selected.length} topics");
                },
                child: Text("Import Selected (${selected.length})"),
              ),
            )
          ],
        );
      }),
    );
  }
}