import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class TaskBrowseScreen extends StatelessWidget {
  const TaskBrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Browse Tasks'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: const Center(
        child: Text('Task Browse Screen - Coming Soon!'),
      ),
    );
  }
}
