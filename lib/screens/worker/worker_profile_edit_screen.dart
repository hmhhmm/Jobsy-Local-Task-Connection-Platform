import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WorkerProfileEditScreen extends StatelessWidget {
  const WorkerProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: const Center(
        child: Text('Worker Profile Edit Screen - Coming Soon!'),
      ),
    );
  }
}
