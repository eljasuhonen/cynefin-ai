import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/topic.dart';
import '../models/question.dart';

final quizTopicsProvider = FutureProvider<List<Topic>>((ref) async {
  final response = await http.get(Uri.parse('https://dad-quiz-api.deno.dev/topics'));
  if (response.statusCode == 200) {
    final List topicsJson = jsonDecode(response.body);
    return topicsJson.map((json) => Topic.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load topics');
  }
});

final quizQuestionProvider = FutureProvider.family<Question, String>((ref, topicId) async {
  final response = await http.get(Uri.parse('https://dad-quiz-api.deno.dev/topics/$topicId/questions'));
  if (response.statusCode == 200) {
    return Question.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Failed to load question');
  }
});
