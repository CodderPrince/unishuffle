import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/student_controller.dart';
import '../../../core/widgets/custom_widgets.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StudentController controller = Get.put(StudentController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Students'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: controller.clearAll,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: "Generate Range",
                    icon: Icons.numbers,
                    onPressed: () => _showRangeDialog(context, controller),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: AppButton(
                    text: "Paste List",
                    icon: Icons.paste,
                    color: Colors.blueGrey,
                    onPressed: () => _showPasteDialog(context, controller),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (val) => controller.searchQuery.value = val,
              decoration: InputDecoration(
                hintText: "Search students...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 10),
            Obx(() => Text(
              "Total: ${controller.students.length} | Active: ${controller.activeStudents.length}",
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            )),
            const Divider(),
            Expanded(
              child: Obx(() {
                var list = controller.filteredStudents;
                if (list.isEmpty) {
                  return const Center(child: Text("No students added yet."));
                }
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    return Card(
                      child: ListTile(
                        title: Text(item.name, style: TextStyle(
                          decoration: item.isAbsent ? TextDecoration.lineThrough : null,
                        )),
                        subtitle: Text("ID: ${item.id}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Checkbox(
                              value: !item.isAbsent,
                              onChanged: (_) => controller.toggleAbsent(item.id),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: () => controller.removeStudent(item.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            AppButton(
              text: "Next: Add Topics",
              icon: Icons.arrow_forward,
              onPressed: () {
                if (controller.activeStudents.isEmpty) {
                  Get.snackbar("Warning", "Add at least one active student to proceed");
                  return;
                }
                Get.toNamed('/topics');
              },
            )
          ],
        ),
      ),
    );
  }

  void _showRangeDialog(BuildContext context, StudentController controller) {
    final prefixController = TextEditingController(text: "CSE-");
    final startController = TextEditingController(text: "101");
    final countController = TextEditingController(text: "30");

    Get.defaultDialog(
      title: "Generate ID Range",
      content: Column(
        children: [
          TextField(controller: prefixController, decoration: const InputDecoration(labelText: "Prefix")),
          TextField(controller: startController, decoration: const InputDecoration(labelText: "Start Number"), keyboardType: TextInputType.number),
          TextField(controller: countController, decoration: const InputDecoration(labelText: "Count"), keyboardType: TextInputType.number),
        ],
      ),
      onConfirm: () {
        int start = int.tryParse(startController.text) ?? 1;
        int count = int.tryParse(countController.text) ?? 0;
        controller.generateRange(prefixController.text, start, count);
        Get.back();
      },
    );
  }

  void _showPasteDialog(BuildContext context, StudentController controller) {
    final pasteController = TextEditingController();
    Get.defaultDialog(
      title: "Paste Raw Text",
      content: TextField(
        controller: pasteController,
        maxLines: 5,
        decoration: const InputDecoration(hintText: "Enter IDs/Names per line"),
      ),
      onConfirm: () {
        controller.parseAndPaste(pasteController.text);
        Get.back();
      },
    );
  }
}