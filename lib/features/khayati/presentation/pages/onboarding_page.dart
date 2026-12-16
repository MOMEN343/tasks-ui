
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/khayati/presentation/providers/onboarding_provider.dart';
import 'package:tasks_ui/features/khayati/presentation/screens/onboarding_screen.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(onboardingProvider);
    final controller = ref.read(onboardingProvider.notifier);

    return OnboardingScreen(
      currentPage: currentPage,
      pageController: controller.pageController,
      onPageChanged: controller.onPageChanged,
      onNext: controller.goToNextPage,
    );
  }
}
