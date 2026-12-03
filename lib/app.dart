import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'navigation_screen.dart';
import 'utils/no_glow_scroll_behavior.dart';

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const NavigationScreen(),
      scrollBehavior: const NoGlowScrollBehavior(),
    );
  }
}