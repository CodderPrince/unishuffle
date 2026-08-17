import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/topic_controller.dart';
import '../models/topic_model.dart';
import '../../../core/widgets/custom_widgets.dart';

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
      appBar: AppBar(title: const Text("Online Topic Library", style: TextStyle(fontWeight: FontWeight.bold))),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF00B377)),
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
                  const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 48),
                  const SizedBox(height: 8),
                  Text(controller.errorMessage.value),
                  const SizedBox(height: 12),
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
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: controller.apiTopics.length,
                  itemBuilder: (context, index) {
                    final topic = controller.apiTopics[index];
                    final isSelected = selected.contains(topic);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: CheckboxListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        activeColor: const Color(0xFF00B377),
                        title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        subtitle: Text("Category: ${topic.category}", style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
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
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: AppButton(
                  text: "Import Selected (${selected.length})",
                  icon: Icons.download_rounded,
                  color: selected.isEmpty ? Colors.grey : const Color(0xFF00B377),
                  onPressed: selected.isEmpty
                      ? () {}
                      : () {
                    controller.importSelectedFromApi(selected);
                    Get.back();
                    Get.snackbar("Success", "Imported ${selected.length} topics");
                  },
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}