
import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/widgets/page_indicator.dart';
import 'package:tasks_ui/core/widgets/onboarding_slide.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_onboarding_config.dart';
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
    return Scaffold(
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.onboardingHorizontalPadding,
            ),
            child: Column(
              children: [
                const SizedBox(
                  height: AppDimensions.onboardingTopSpacing,
                ),
                PageIndicator(
                  currentPage: currentPage,
                  pageCount: KhayatiAssets.onboardingImages.length,
                ),
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: KhayatiAssets.onboardingImages.length,
                    onPageChanged: onPageChanged,
                    itemBuilder: (context, index) {
                      return OnboardingSlide(
                        image: KhayatiAssets.onboardingImages[index],
                        title: KhayatiStrings.onboardingTitles[index],
                        subtitle: KhayatiStrings.onboardingSubtitles[index],
                        buttonLabel:
                            KhayatiStrings.onboardingButtonLabels[index],
                        primaryColor: AppColors.khayatiPrimary,
                        showLoginButton:
                            KhayatiOnboardingConfig.showLoginButton[index],
                        loginLabel: KhayatiStrings.login,
                        onNext: onNext,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
