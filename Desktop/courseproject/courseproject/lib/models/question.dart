class Question {
  final int id;
  final String question;
  final List<String> options;
  final String answerPostPath;
  final String? imageUrl;  // Optional image URL for image-based questions

  Question({
    required this.id,
    required this.question,
    required this.options,
    required this.answerPostPath,
    this.imageUrl,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      answerPostPath: json['answer_post_path'],
      imageUrl: json['image_url'],
    );
  }
}