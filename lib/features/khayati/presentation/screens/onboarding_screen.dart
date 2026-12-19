import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_onboarding_config.dart';
import 'package:tasks_ui/core/managers/app_strings.dart';
import 'package:tasks_ui/core/widgets/onboarding_view.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_strings.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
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
    return OnboardingView(
      currentPage: currentPage,
      pageController: pageController,
      onPageChanged: onPageChanged,
      onNext: onNext,
      images: KhayatiAssets.onboardingImages,
      titles: KhayatiStrings.onboardingTitles,
      subtitles: KhayatiStrings.onboardingSubtitles,
      buttonLabels: AppStrings.onboardingButtonLabels,
      showLoginButtons: AppOnboardingConfig.showLoginButton,
      loginLabel: KhayatiStrings.login,
      primaryColor: AppColors.khayatiPrimary,
    );
  }
}
