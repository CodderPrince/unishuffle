import 'dart:math';
import 'package:get/get.dart';
import '../../students/models/student_model.dart';
import '../../topics/models/topic_model.dart';
import '../../groups/models/group_model.dart';

class LotteryController extends GetxController {
  var numberOfGroups = 5.obs;
  var generatedGroups = <Group>[].obs;
  var isShuffling = false.obs;

  void generateShuffle(List<Student> students, List<Topic> topics) async {
    if (students.isEmpty) return;

    isShuffling.value = true;
    await Future.delayed(const Duration(seconds: 1)); // Simulating shuffling process

    List<Student> pool = List.from(students)..shuffle(Random());
    List<Topic> topicPool = List.from(topics)..shuffle(Random());

    int groupCount = numberOfGroups.value;
    if (groupCount <= 0) groupCount = 1;

    List<List<Student>> groupedMembers = List.generate(groupCount, (_) => []);

    for (int i = 0; i < pool.length; i++) {
      groupedMembers[i % groupCount].add(pool[i]);
    }

    List<Group> results = [];
    for (int i = 0; i < groupCount; i++) {
      Topic? assignedTopic = (i < topicPool.length) ? topicPool[i] : null;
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