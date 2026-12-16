import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';

abstract final class AppTextStyles {
  static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle smallRegular = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // Onboarding & Splash
  static const TextStyle onboardingTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static const TextStyle onboardingSubtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitle,
  );

  static const TextStyle loginButton = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitle,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.subtitle,
  );

  static const TextStyle splashSubtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );
}
