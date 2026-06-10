import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  double _getLogoSize(double screenWidth) {
    if (screenWidth < 360) return 76;
    if (screenWidth < 600) return 92;
    return 108;
  }

  double _getIconSize(double logoSize) {
    return logoSize * 0.5;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final logoSize = _getLogoSize(screenWidth);
    final iconSize = _getIconSize(logoSize);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(logoSize * 0.25),
          ),
          child: Icon(
            Icons.task_alt_rounded,
            color: AppColors.white,
            size: iconSize,
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          AppConstants.appName,
          textAlign: TextAlign.center,
          style: AppTextStyles.headingLarge,
        ),
        const SizedBox(height: 8),
        const Text(
          'Kelola task harian dengan mudah',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
