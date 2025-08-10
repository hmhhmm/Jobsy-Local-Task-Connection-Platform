import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PostTaskScreen extends StatelessWidget {
  const PostTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Task'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: const Center(
        child: Text('Post Task Screen - Coming Soon!'),
      ),
    );
  }
}
