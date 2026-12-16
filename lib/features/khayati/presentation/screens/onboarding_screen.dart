import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_button_styles.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_dimensions.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_onboarding_config.dart';
import 'package:tasks_ui/features/khayati/presentation/providers/onboarding_provider.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/widgets/page_indicator.dart';
import 'package:tasks_ui/core/widgets/primary_button.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_strings.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_text_styles.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(onboardingProvider);
    final controller = ref.read(onboardingProvider.notifier);
    return Scaffold(
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: KhayatiDimensions.onboardingHorizontalPadding,
            ),
            child: Column(
              children: [
                const SizedBox(height: KhayatiDimensions.onboardingTopSpacing),
                PageIndicator(
                  currentPage: currentPage,
                  pageCount: KhayatiAssets.onboardingImages.length,
                ),
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: KhayatiAssets.onboardingImages.length,
                    onPageChanged: controller.onPageChanged,
                    itemBuilder: (context, index) {
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          return Column(
                            children: [
                              SizedBox(
                                height:
                                    KhayatiDimensions.onboardingContentHeight(
                                      constraints.maxHeight,
                                    ),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: KhayatiDimensions.onboardingImageTopPadding),
                                        child: Image.asset(
                                          KhayatiAssets.onboardingImages[index],
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: KhayatiDimensions.onboardingImageTextSpacing),

                                    Text(
                                      KhayatiStrings.onboardingTitles[index],
                                      style: KhayatiTextStyles.onboardingTitle,
                                      textAlign: TextAlign.center,
                                    ),

                                    const SizedBox(height: KhayatiDimensions.onboardingTitleSubtitleSpacing),

                                    Text(
                                      KhayatiStrings.onboardingSubtitles[index],
                                      style:
                                          KhayatiTextStyles.onboardingSubtitle,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              // منطقة الأزرار
                              PrimaryButton(
                                label: KhayatiStrings
                                    .onboardingButtonLabels[index],
                                backgroundColor: AppColors.khayatiPrimary,
                                onPressed: controller.goToNextPage,
                              ),

                              SizedBox(
                                height: KhayatiDimensions.onboardingLoginAreaHeight,
                                child: KhayatiOnboardingConfig.showLoginButton[index]
                                    ? Center(
                                        child: TextButton(
                                          style: KhayatiButtonStyles.onboardingLoginButton,
                                          onPressed: () {},
                                          child: Text(
                                            KhayatiStrings.login,
                                            style:
                                                KhayatiTextStyles.loginButton,
                                          ),
                                        ),
                                      )
                                    : null,
                              ),

                              const SizedBox(height: KhayatiDimensions.onboardingBottomSpacing),
                            ],
                          );
                        },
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
