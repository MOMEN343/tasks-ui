
import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_button_styles.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/theme/app_text_styles.dart';
import 'package:tasks_ui/core/widgets/primary_button.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.primaryColor,
    required this.showLoginButton,
    required this.loginLabel,
    required this.onNext,
  });

  final String image;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final Color primaryColor;
  final bool showLoginButton;
  final String loginLabel;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            SizedBox(
              height: AppDimensions.onboardingContentHeight(
                constraints.maxHeight,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: AppDimensions.onboardingImageTopPadding,
                      ),
                      child: Image.asset(image, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(
                    height: AppDimensions.onboardingImageTextSpacing,
                  ),
                  Text(
                    title,
                    style: AppTextStyles.onboardingTitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: AppDimensions.onboardingTitleSubtitleSpacing,
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.onboardingSubtitle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Spacer(),
            PrimaryButton(
              label: buttonLabel,
              backgroundColor: primaryColor,
              onPressed: onNext,
            ),
            SizedBox(
              height: AppDimensions.onboardingLoginAreaHeight,
              child: showLoginButton
                  ? Center(
                      child: TextButton(
                        style: AppButtonStyles.onboardingLoginButton,
                        onPressed: () {},
                        child: Text(
                          loginLabel,
                          style: AppTextStyles.loginButton,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(
              height: AppDimensions.onboardingBottomSpacing,
            ),
          ],
        );
      },
    );
  }
}
