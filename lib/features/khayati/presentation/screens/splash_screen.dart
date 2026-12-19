import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/widgets/splash_view.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_strings.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashView(
      backgroundColor: AppColors.khayatiPrimary,
      logoAsset: KhayatiAssets.khayatiLogo,
      subtitle: KhayatiStrings.khayatiSplashSubtitle,
    );
  }
}
