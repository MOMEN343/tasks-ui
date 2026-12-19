import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/controllers/onboarding_controller.dart';

final joudOnboardingProvider = NotifierProvider<OnboardingController, int>(
  OnboardingController.new,
);
