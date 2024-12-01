class Topic {
  final int id;
  final String name;
  final String questionPath;

  Topic({required this.id, required this.name, required this.questionPath});

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      id: json['id'],
      name: json['name'],
      questionPath: json['question_path'],
    );
  }
} 