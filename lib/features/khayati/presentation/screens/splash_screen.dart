import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/theme/app_text_styles.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_strings.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.khayatiPrimary,
      body: Stack(
        children: [
          Center(
            child: SvgPicture.asset(
              KhayatiAssets.khayatiLogo,
              width: AppDimensions.splashLogoWidth,
              fit: BoxFit.contain,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: AppDimensions.splashSubtitleBottomPadding,
              ),
              child: Text(
                KhayatiStrings.khayatiSplashSubtitle,
                style: AppTextStyles.splashSubtitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
