import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/presentation/controllers/joud_onboarding_controller.dart';

final joudOnboardingProvider = NotifierProvider<JoudOnboardingController, int>(
  JoudOnboardingController.new,
);
