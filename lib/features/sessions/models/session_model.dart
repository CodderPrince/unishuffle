import '../../groups/models/group_model.dart';

class Session {
  final String id;
  final String title;
  final String date;
  final List<Group> groups;
  final int totalStudents;

  Session({
    required this.id,
    required this.title,
    required this.date,
    required this.groups,
    required this.totalStudents,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'date': date,
    'groups': groups.map((e) => e.toJson()).toList(),
    'totalStudents': totalStudents,
  };

  factory Session.fromJson(Map<String, dynamic> json) => Session(
    id: json['id'],
    title: json['title'],
    date: json['date'],
    groups: (json['groups'] as List)
        .map((e) => Group.fromJson(e))
        .toList(),
    totalStudents: json['totalStudents'],
  );
}