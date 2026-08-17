import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../lottery/controllers/lottery_controller.dart';
import '../../../core/widgets/custom_widgets.dart';

class GroupConfigScreen extends StatelessWidget {
  const GroupConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LotteryController controller = Get.put(LotteryController());

    return Scaffold(
      appBar: AppBar(title: const Text("Group Configuration", style: TextStyle(fontWeight: FontWeight.bold))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: "Number of Groups",
                subtitle: "Select how many groups you want to split the active students into.",
              ),
              const SizedBox(height: 32),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: Obx(() => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF00B377),
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: controller.numberOfGroups.value > 1
                            ? () => controller.numberOfGroups.value--
                            : null,
                        icon: const Icon(Icons.remove_rounded, size: 24, color: Colors.white),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32.0),
                        child: Text(
                          "${controller.numberOfGroups.value}",
                          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF00B377),
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => controller.numberOfGroups.value++,
                        icon: const Icon(Icons.add_rounded, size: 24, color: Colors.white),
                      ),
                    ],
                  )),
                ),
              ),
              const Spacer(),
              AppButton(
                text: "Start Shuffle",
                icon: Icons.casino_rounded,
                onPressed: () => Get.toNamed('/lottery'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}