import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';

abstract final class JoudHomeDecorations {
  static const BoxDecoration card = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.all(
      Radius.circular(JoudHomeDimensions.cardRadius),
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.cardShadow,
        blurRadius: JoudHomeDimensions.cardShadowBlur,
        offset: JoudHomeDimensions.cardShadowOffset,
      ),
    ],
  );
}
