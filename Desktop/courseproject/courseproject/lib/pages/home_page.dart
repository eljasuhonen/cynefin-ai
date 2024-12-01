import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../services/quiz_service.dart';

class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicsAsyncValue = ref.watch(quizTopicsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Topics'),  
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),  
            onPressed: () => context.go('/statistics'),
          ),
        ],
      ),
      body: topicsAsyncValue.when(
        data: (topics) => ListView.builder(
          itemCount: topics.length,
          itemBuilder: (context, index) {
            final topic = topics[index];
            return ListTile(
              title: Text(topic.name),
              onTap: () => context.go('/question/${topic.id}'),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()), 
        error: (error, _) => const Center(child: Text('Error loading topics')),  
      ),
    );
  }
}