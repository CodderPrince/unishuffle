class Topic {
  final String id;
  final String title;
  final String category;

  Topic({
    required this.id,
    required this.title,
    this.category = 'General',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
  };

  factory Topic.fromJson(Map<String, dynamic> json) => Topic(
    id: json['id'].toString(),
    title: json['title'] ?? json['name'] ?? '',
    category: json['category'] ?? 'General',
  );
}