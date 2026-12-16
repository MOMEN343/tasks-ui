import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/theme/app_theme.dart';
import 'package:tasks_ui/core/widgets/onboarding_slide.dart';
import 'package:tasks_ui/core/widgets/page_indicator.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_onboarding_config.dart';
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
      child: Scaffold(
        body: SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.onboardingHorizontalPadding,
              ),
              child: Column(
                children: [
                  const SizedBox(height: AppDimensions.onboardingTopSpacing),
                  PageIndicator(
                    currentPage: currentPage,
                    pageCount: JoudAssets.onboardingImages.length,
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: pageController,
                      itemCount: JoudAssets.onboardingImages.length,
                      onPageChanged: onPageChanged,
                      itemBuilder: (context, index) {
                        return OnboardingSlide(
                          image: JoudAssets.onboardingImages[index],
                          title: JoudStrings.onboardingTitles[index],
                          subtitle: JoudStrings.onboardingSubtitles[index],
                          buttonLabel:
                              JoudStrings.onboardingButtonLabels[index],
                          primaryColor: AppColors.joudPrimary,
                          showLoginButton:
                              JoudOnboardingConfig.showLoginButton[index],
                          loginLabel: JoudStrings.login,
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
      ),
    );
  }
}
