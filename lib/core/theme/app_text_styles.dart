import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  // Font sizes
  static const double xs = 12;
  static const double sm = 14;
  static const double md = 16;
  static const double lg = 18;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 28;

  // Font weights
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // General text styles
  static const TextStyle bodySmall = TextStyle(
    fontSize: sm,
    fontWeight: regular,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: md,
    fontWeight: regular,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: lg,
    fontWeight: regular,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  // Semi bold text styles
  static const TextStyle semiBoldSmall = TextStyle(
    fontSize: sm,
    fontWeight: semiBold,
    color: AppColors.textPrimary,
  );

  static const TextStyle semiBoldMedium = TextStyle(
    fontSize: md,
    fontWeight: semiBold,
    color: AppColors.textPrimary,
  );

  static const TextStyle semiBoldLarge = TextStyle(
    fontSize: lg,
    fontWeight: semiBold,
    color: AppColors.textPrimary,
  );

  // Bold text styles
  static const TextStyle boldSmall = TextStyle(
    fontSize: sm,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle boldMedium = TextStyle(
    fontSize: md,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle boldLarge = TextStyle(
    fontSize: lg,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingSmall = TextStyle(
    fontSize: xl,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: xxl,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingLarge = TextStyle(
    fontSize: xxxl,
    fontWeight: bold,
    color: AppColors.textPrimary,
  );

  // Feature-specific styles
  static const TextStyle splashTitle = TextStyle(
    fontSize: xxxl,
    fontWeight: bold,
    color: AppColors.textPrimary,
    letterSpacing: 0.2,
  );

  static const TextStyle splashSubtitle = TextStyle(
    fontSize: sm,
    fontWeight: regular,
    color: AppColors.textSecondary,
    height: 1.5,
  );
}
