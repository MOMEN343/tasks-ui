import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_durations.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_onboarding_config.dart';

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
    final lastPage = KhayatiOnboardingConfig.pageCount - 1;
    if (state < lastPage) {
      await pageController.nextPage(
        duration: KhayatiDurations.onboardingPageTransition,
        curve: Curves.easeInOut,
      );
    }
  }
}
