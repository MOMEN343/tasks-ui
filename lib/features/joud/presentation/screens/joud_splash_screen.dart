import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/widgets/splash_view.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudSplashScreen extends StatelessWidget {
  const JoudSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashView(
      backgroundColor: AppColors.joudPrimary,
      logoAsset: JoudAssets.joudLogo,
      subtitle: JoudStrings.joudSplashSubtitle,
    );
  }
}
