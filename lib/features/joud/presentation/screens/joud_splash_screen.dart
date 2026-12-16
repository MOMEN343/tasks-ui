import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/theme/app_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudSplashScreen extends StatelessWidget {
  const JoudSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.joudPrimary,
      body: Stack(
        children: [
          Center(
            child: SvgPicture.asset(
              JoudAssets.joudLogo,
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
                JoudStrings.joudSplashSubtitle,
                style: AppTextStyles.splashSubtitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
