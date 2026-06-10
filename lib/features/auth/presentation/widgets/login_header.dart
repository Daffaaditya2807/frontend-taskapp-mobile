import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.task_alt_rounded,
            color: AppColors.white,
            size: 30,
          ),
        ),
        const SizedBox(height: 28),
        const Text('Selamat Datang', style: AppTextStyles.headingLarge),
        const SizedBox(height: 8),
        const Text(
          'Masuk ke ${AppConstants.appName} untuk mengelola task kamu.',
          style: AppTextStyles.bodySmall,
        ),
      ],
    );
  }
}
