import '../../students/models/student_model.dart';
import '../../topics/models/topic_model.dart';

class Group {
  final int groupNumber;
  final List<Student> members;
  final Topic? topic;

  Group({
    required this.groupNumber,
    required this.members,
    this.topic,
  });

  Map<String, dynamic> toJson() => {
    'groupNumber': groupNumber,
    'members': members.map((e) => e.toJson()).toList(),
    'topic': topic?.toJson(),
  };

  factory Group.fromJson(Map<String, dynamic> json) => Group(
    groupNumber: json['groupNumber'],
    members: (json['members'] as List)
        .map((e) => Student.fromJson(e))
        .toList(),
    topic: json['topic'] != null ? Topic.fromJson(json['topic']) : null,
  );
}