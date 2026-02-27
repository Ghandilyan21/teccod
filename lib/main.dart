import 'package:flutter/material.dart';
import 'package:teccod_task/core/dependency_injection.dart';
import 'package:teccod_task/core/route/router.dart';
import 'package:teccod_task/core/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      title: 'Teccod Task',
      routerConfig: AppRouter.appRouter,
    );
  }
}
