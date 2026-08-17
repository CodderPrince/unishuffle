import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/student_controller.dart';
import '../../../core/widgets/custom_widgets.dart';

void showRangeDialog(BuildContext context, StudentController controller) {
  final prefixController = TextEditingController(text: "CSE-");
  final startController = TextEditingController(text: "101");
  final countController = TextEditingController(text: "30");
  final formKey = GlobalKey<FormState>();

  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Generate ID Range", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                TextFormField(
                  controller: prefixController,
                  decoration: InputDecoration(
                    labelText: "Prefix",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: startController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Start Number",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) return "Start number is required";
                    if (int.tryParse(val) == null) return "Enter a valid integer";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: countController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Count",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) return "Count is required";
                    final parsed = int.tryParse(val);
                    if (parsed == null || parsed <= 0) return "Count must be greater than 0";
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                AppButton(
                  text: "Generate",
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      int start = int.parse(startController.text.trim());
                      int count = int.parse(countController.text.trim());
                      controller.generateRange(prefixController.text.trim(), start, count);
                      Get.back();
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

void showPasteDialog(BuildContext context, StudentController controller) {
  final pasteController = TextEditingController();

  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Paste Raw Text", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                controller: pasteController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Enter IDs or Names per line...",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              AppButton(
                text: "Import List",
                onPressed: () {
                  if (pasteController.text.trim().isEmpty) {
                    Get.snackbar(
                      "Validation Error",
                      "Please paste or type text before importing.",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.orangeAccent,
                      colorText: Colors.white,
                    );
                    return;
                  }
                  controller.parseAndPaste(pasteController.text);
                  Get.back();
                },
              )
            ],
          ),
        ),
      ),
    ),
  );
}