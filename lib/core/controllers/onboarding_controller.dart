import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/managers/app_durations.dart';
import 'package:tasks_ui/core/managers/app_onboarding_config.dart';

class OnboardingController extends Notifier<int> {
  late final PageController pageController;

  @override
  int build() {
    pageController = PageController();

    ref.onDispose(pageController.dispose);

    return 0;
  }

  void onPageChanged(int index) {
    state = index;
  }

  Future<void> goToNextPage() async {
    final lastPage = AppOnboardingConfig.pageCount - 1;
    if (state < lastPage) {
      await pageController.nextPage(
        duration: AppDurations.onboardingPageTransition,
        curve: Curves.easeInOut,
      );
    }
  }
}
