import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';  // Use relative path

void main() {
  testWidgets('QuizApp initial load test', (WidgetTester tester) async {
    // Build the QuizApp and trigger a frame.
    await tester.pumpWidget(const QuizApp()); // Add const to fix the performance warning

    // Verify that the home page shows the "Quiz Topics" title.
    expect(find.text('Quiz Topics'), findsOneWidget);

    // Verify that no topics are loaded yet (assuming the topics haven't loaded instantly).
    expect(find.byType(ListTile), findsNothing);

    // Simulate a frame after topics have loaded (mock API responses for better testing).
    await tester.pumpAndSettle();

    // Verify that topics have loaded (mock this step in a real test).
    // For example, assume one topic is loaded:
    // expect(find.text('Basic arithmetics'), findsOneWidget);  // Example check
  });
}
