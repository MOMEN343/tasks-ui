import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/controllers/onboarding_controller.dart';

final onboardingProvider = NotifierProvider<OnboardingController, int>(
  OnboardingController.new,
);
