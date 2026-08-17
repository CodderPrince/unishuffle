class Student {
  final String id;
  final String name;
  bool isAbsent;

  Student({
    required this.id,
    required this.name,
    this.isAbsent = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'isAbsent': isAbsent,
  };

  factory Student.fromJson(Map<String, dynamic> json) => Student(
    id: json['id'],
    name: json['name'],
    isAbsent: json['isAbsent'] ?? false,
  );
}