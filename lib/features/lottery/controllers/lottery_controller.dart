import 'dart:math';
import 'package:get/get.dart';
import '../../students/models/student_model.dart';
import '../../topics/models/topic_model.dart';
import '../../groups/models/group_model.dart';

class LotteryController extends GetxController {
  var numberOfGroups = 5.obs;
  var generatedGroups = <Group>[].obs;
  var isShuffling = false.obs;

  Future<void> generateShuffle(List<Student> students, List<Topic> topics) async {
    if (students.isEmpty) return;

    isShuffling.value = true;
    await Future.delayed(const Duration(seconds: 1));

    List<Student> pool = List.from(students)..shuffle(Random());
    int groupCount = numberOfGroups.value;
    if (groupCount <= 0) groupCount = 1;

    List<List<Student>> groupedMembers = List.generate(groupCount, (_) => []);

    for (int i = 0; i < pool.length; i++) {
      groupedMembers[i % groupCount].add(pool[i]);
    }

    List<Group> results = [];
    final random = Random();

    for (int i = 0; i < groupCount; i++) {
      Topic? assignedTopic;
      if (topics.isNotEmpty) {
        if (topics.length == 1) {
          // If 1 topic exists, assign it to all groups
          assignedTopic = topics.first;
        } else {
          // If multiple topics exist, pick randomly from topics pool
          assignedTopic = topics[random.nextInt(topics.length)];
        }
      }

      results.add(Group(
        groupNumber: i + 1,
        members: groupedMembers[i],
        topic: assignedTopic,
      ));
    }

    generatedGroups.assignAll(results);
    isShuffling.value = false;
  }
}