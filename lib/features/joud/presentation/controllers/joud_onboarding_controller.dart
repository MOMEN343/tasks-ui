import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/managers/app_durations.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_onboarding_config.dart';

class JoudOnboardingController extends Notifier<int> {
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
    final lastPage = JoudOnboardingConfig.pageCount - 1;
    if (state < lastPage) {
      await pageController.nextPage(
        duration: AppDurations.onboardingPageTransition,
        curve: Curves.easeInOut,
      );
    }
  }
}
