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
      appBar: AppBar(title: const Text("Group Configuration")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              title: "Number of Groups",
              subtitle: "Select how many groups you want to split the active students into.",
            ),
            const SizedBox(height: 20),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  onPressed: controller.numberOfGroups.value > 1
                      ? () => controller.numberOfGroups.value--
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    "${controller.numberOfGroups.value}",
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton.filled(
                  onPressed: () => controller.numberOfGroups.value++,
                  icon: const Icon(Icons.add),
                ),
              ],
            )),
            const Spacer(),
            AppButton(
              text: "Start Lottery",
              icon: Icons.casino,
              onPressed: () => Get.toNamed('/lottery'),
            ),
          ],
        ),
      ),
    );
  }
}