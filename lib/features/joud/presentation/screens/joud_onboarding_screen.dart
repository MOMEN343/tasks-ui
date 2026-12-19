import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_onboarding_config.dart';
import 'package:tasks_ui/core/managers/app_strings.dart';
import 'package:tasks_ui/core/theme/app_theme.dart';
import 'package:tasks_ui/core/widgets/onboarding_view.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudOnboardingScreen extends StatelessWidget {
  const JoudOnboardingScreen({
    super.key,
    required this.currentPage,
    required this.pageController,
    required this.onPageChanged,
    required this.onNext,
  });

  final int currentPage;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.joud,
      child: OnboardingView(
        currentPage: currentPage,
        pageController: pageController,
        onPageChanged: onPageChanged,
        onNext: onNext,
        images: JoudAssets.onboardingImages,
        titles: JoudStrings.onboardingTitles,
        subtitles: JoudStrings.onboardingSubtitles,
        buttonLabels: AppStrings.onboardingButtonLabels,
        showLoginButtons: AppOnboardingConfig.showLoginButton,
        loginLabel: JoudStrings.login,
        primaryColor: AppColors.joudPrimary,
      ),
    );
  }
}
