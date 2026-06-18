import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/router/app_router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: TestTaskApp(),
    ),
  );
}

class TestTaskApp extends ConsumerWidget {
  const TestTaskApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Test Task',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2AABEE)),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
