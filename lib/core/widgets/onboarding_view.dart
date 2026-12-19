import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/widgets/onboarding_slide.dart';
import 'package:tasks_ui/core/widgets/page_indicator.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({
    super.key,
    required this.currentPage,
    required this.pageController,
    required this.onPageChanged,
    required this.onNext,
    required this.images,
    required this.titles,
    required this.subtitles,
    required this.buttonLabels,
    required this.showLoginButtons,
    required this.loginLabel,
    required this.primaryColor,
  });

  final int currentPage;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onNext;
  final List<String> images;
  final List<String> titles;
  final List<String> subtitles;
  final List<String> buttonLabels;
  final List<bool> showLoginButtons;
  final String loginLabel;
  final Color primaryColor;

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
                const SizedBox(height: AppDimensions.onboardingTopSpacing),
                PageIndicator(
                  currentPage: currentPage,
                  pageCount: images.length,
                ),
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: images.length,
                    onPageChanged: onPageChanged,
                    itemBuilder: (context, index) {
                      return OnboardingSlide(
                        image: images[index],
                        title: titles[index],
                        subtitle: subtitles[index],
                        buttonLabel: buttonLabels[index],
                        primaryColor: primaryColor,
                        showLoginButton: showLoginButtons[index],
                        loginLabel: loginLabel,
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
