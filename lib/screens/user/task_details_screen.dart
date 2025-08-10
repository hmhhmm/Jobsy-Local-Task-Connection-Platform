import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class TaskDetailsScreen extends StatelessWidget {
  final String taskId;
  
  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: Center(
        child: Text('Task Details Screen - Coming Soon! (Task ID: $taskId)'),
      ),
    );
  }
}
