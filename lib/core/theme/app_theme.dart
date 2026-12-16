
import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_strings.dart';

abstract final class AppTheme {
  static ThemeData get khayati => _buildTheme(
        primaryColor: AppColors.khayatiPrimary,
      );

  static ThemeData get joud => _buildTheme(
        primaryColor: AppColors.joudPrimary,
      );

  static ThemeData _buildTheme({
    required Color primaryColor,
  }) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppStrings.fontFamily,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
      ),
    );
  }
}
