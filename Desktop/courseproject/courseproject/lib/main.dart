import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'pages/home_page.dart';
import 'pages/question_page.dart';
import 'pages/statistics_page.dart';

void main() {
  runApp(const ProviderScope(child: QuizApp()));
}

class QuizApp extends StatelessWidget {
  const QuizApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define GoRouter routes
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(), // Define home route
        ),
        GoRoute(
          path: '/statistics',
          builder: (context, state) => const StatisticsPage(), // Define statistics route
        ),
        GoRoute(
          path: '/question/:topicId',
          builder: (context, state) {
            final topicId = state.pathParameters['topicId']!; // Extract topicId
            return QuestionPage(topicId: topicId); // Pass topicId to QuestionPage
          },
        ),
      ],
    );

    // Return MaterialApp.router for router-based navigation
    return MaterialApp.router(
      routerConfig: router,
      title: 'Quiz App - Pick a topic below!',
    );
  }
}