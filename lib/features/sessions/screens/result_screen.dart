import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../lottery/controllers/lottery_controller.dart';
import '../../lottery/widgets/result_group_card.dart';
import '../../students/controllers/student_controller.dart';
import '../controllers/session_controller.dart';
import '../../../core/widgets/custom_widgets.dart';
import '../../../core/services/pdf_service.dart';

class ResultScreen extends StatelessWidget {
  final String? sessionTitle;

  const ResultScreen({super.key, this.sessionTitle});

  @override
  Widget build(BuildContext context) {
    final LotteryController lotteryController = Get.isRegistered<LotteryController>()
        ? Get.find<LotteryController>()
        : Get.put(LotteryController());

    final StudentController studentController = Get.isRegistered<StudentController>()
        ? Get.find<StudentController>()
        : Get.put(StudentController());

    final SessionController sessionController = Get.isRegistered<SessionController>()
        ? Get.find<SessionController>()
        : Get.put(SessionController());

    final sessionNameController = TextEditingController(text: sessionTitle ?? '');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          sessionTitle != null ? sessionTitle! : "Shuffle Complete",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Obx(() {
                  final groups = lotteryController.generatedGroups;
                  if (groups.isEmpty) {
                    return const Center(
                      child: Text("No groups generated yet."),
                    );
                  }

                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: groups.length,
                    itemBuilder: (context, index) {
                      return ResultGroupCard(group: groups[index]);
                    },
                  );
                }),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        side: const BorderSide(color: Color(0xFF00B377)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      icon: const Icon(Icons.picture_as_pdf_rounded, color: Color(0xFF00B377)),
                      label: const Text(
                        "Export PDF",
                        style: TextStyle(color: Color(0xFF00B377), fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        PdfService.exportAndPrintPdf(
                          lotteryController.generatedGroups,
                          sessionTitle ?? "Lottery Session",
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      text: "Save Session",
                      icon: Icons.save_rounded,
                      onPressed: () {
                        Get.dialog(
                          Dialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Save Session", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 12),
                                  TextField(
                                    controller: sessionNameController,
                                    decoration: InputDecoration(
                                      hintText: "Session Name (e.g., CSE 401)",
                                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  AppButton(
                                    text: "Confirm Save",
                                    onPressed: () {
                                      sessionController.saveSession(
                                        sessionNameController.text,
                                        lotteryController.generatedGroups,
                                        studentController.activeStudents.length,
                                      );
                                      Get.back();
                                      Get.offAllNamed('/home');
                                      Get.snackbar("Saved", "Session saved successfully!");
                                    },
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}