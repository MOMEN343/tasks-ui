import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/presentation/providers/joud_onboarding_provider.dart';
import 'package:tasks_ui/features/joud/presentation/screens/joud_onboarding_screen.dart';

class JoudOnboardingPage extends ConsumerWidget {
  const JoudOnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(joudOnboardingProvider);
    final controller = ref.read(joudOnboardingProvider.notifier);

    return JoudOnboardingScreen(
      currentPage: currentPage,
      pageController: controller.pageController,
      onPageChanged: controller.onPageChanged,
      onNext: controller.goToNextPage,
    );
  }
}
