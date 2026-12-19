import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/theme/app_text_styles.dart';

class SplashView extends StatelessWidget {
  const SplashView({
    super.key,
    required this.backgroundColor,
    required this.logoAsset,
    required this.subtitle,
  });

  final Color backgroundColor;
  final String logoAsset;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          Center(
            child: SvgPicture.asset(
              logoAsset,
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
              child: Text(subtitle, style: AppTextStyles.splashSubtitle),
            ),
          ),
        ],
      ),
    );
  }
}
