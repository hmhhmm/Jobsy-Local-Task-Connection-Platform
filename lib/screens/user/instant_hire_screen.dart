import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class InstantHireScreen extends StatefulWidget {
  const InstantHireScreen({super.key});

  @override
  State<InstantHireScreen> createState() => _InstantHireScreenState();
}

class _InstantHireScreenState extends State<InstantHireScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instant Hire'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textInverse,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.flash_on,
              size: 64,
              color: AppColors.primary,
            ),
            SizedBox(height: 16),
            Text(
              'Instant Hire Coming Soon!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Quickly hire verified workers for urgent tasks',
              style: TextStyle(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
