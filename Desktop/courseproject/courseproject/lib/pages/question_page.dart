import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/question.dart';
import '../services/quiz_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class QuestionPage extends ConsumerStatefulWidget {
  final String topicId;

  const QuestionPage({required this.topicId, Key? key}) : super(key: key);

  @override
  ConsumerState<QuestionPage> createState() => _QuestionPageState();
}

class _QuestionPageState extends ConsumerState<QuestionPage> {
  String? selectedAnswer;
  bool isAnswered = false;
  bool isCorrect = false;

  Future<void> submitAnswer(Question question, String answer) async {
    try {
      final response = await http.post(
        Uri.parse('https://dad-quiz-api.deno.dev${question.answerPostPath}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'answer': answer}),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        if (!mounted) return; // Prevent using BuildContext if widget is not mounted
        setState(() {
          isAnswered = true;
          isCorrect = result['correct'] == true;
        });

        // Show feedback to the user
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isCorrect
                ? 'Correct Answer! Moving to the next question...'
                : 'Incorrect Answer! Try again.'),
          ),
        );

        if (isCorrect) {
          // Wait for 1 second before moving to the next question
          await Future.delayed(const Duration(seconds: 1));
          if (mounted) {
            setState(() {
              isAnswered = false; // Reset the state for the next question
              selectedAnswer = null;
            });
            // Call ref.refresh and ensure you await it properly.
            // `ref.refresh` does return a future that should be awaited if used inside an async function.
            await ref.refresh(quizQuestionProvider(widget.topicId).future);
          }
        } else {
          // If the answer is incorrect, allow the user to retry by resetting `isAnswered`.
          await Future.delayed(const Duration(seconds: 1));
          setState(() {
            isAnswered = false; // Allow user to try again
          });
        }
      } else {
        _showErrorMessage();
      }
    } catch (e) {
      _showErrorMessage();
    }
  }

  void _showErrorMessage() {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error submitting answer. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final questionAsyncValue = ref.watch(quizQuestionProvider(widget.topicId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => context.go('/'),
          ),
        ],
      ),
      body: questionAsyncValue.when(
        data: (question) => SingleChildScrollView(
          // Wrap content in SingleChildScrollView to prevent overflow
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (question.imageUrl != null)
                  Image.network(question.imageUrl!), // Display image if available

                const SizedBox(height: 16),

                Text(
                  question.question,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                // Display options
                ...question.options.map((option) => ListTile(
                      title: Text(option),
                      tileColor: (isAnswered && option == selectedAnswer)
                          ? (isCorrect ? Colors.green : Colors.red)
                          : null, // Color the option based on correctness after answer
                      onTap: () {
                        if (!isAnswered) {
                          setState(() {
                            selectedAnswer = option;
                          });
                          submitAnswer(question, option); // Submit the selected answer
                        }
                      },
                    )),
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()), // Show loading spinner
        error: (error, _) => const Center(child: Text('Error loading question')), // Show error message
      ),
    );
  }
}