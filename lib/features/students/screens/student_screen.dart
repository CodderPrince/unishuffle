import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/student_controller.dart';
import '../widgets/student_dialogs.dart';
import '../widgets/student_list_item.dart';
import '../../../core/widgets/custom_widgets.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StudentController controller = Get.put(StudentController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Students', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent),
            tooltip: 'Clear All',
            onPressed: controller.clearAll,
          )
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: "Generate Range",
                      icon: Icons.numbers_rounded,
                      onPressed: () => showRangeDialog(context, controller),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppButton(
                      text: "Paste List",
                      icon: Icons.paste_rounded,
                      color: Colors.blueGrey,
                      onPressed: () => showPasteDialog(context, controller),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                onChanged: (val) => controller.searchQuery.value = val,
                decoration: InputDecoration(
                  hintText: "Search students...",
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Obx(() => Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B377).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Total: ${controller.students.length}  |  Active: ${controller.activeStudents.length}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF00B377),
                  ),
                ),
              )),
              const SizedBox(height: 8),
              Expanded(
                child: Obx(() {
                  var list = controller.filteredStudents;
                  if (list.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_off_rounded, size: 48, color: Theme.of(context).disabledColor),
                          const SizedBox(height: 8),
                          const Text("No students added yet.", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      return StudentListItem(
                        item: item,
                        onToggleAbsent: (_) => controller.toggleAbsent(item.id),
                        onRemove: () => controller.removeStudent(item.id),
                      );
                    },
                  );
                }),
              ),
              const SizedBox(height: 8),
              AppButton(
                text: "Next: Add Topics",
                icon: Icons.arrow_forward_rounded,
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
      ),
    );
  }
}