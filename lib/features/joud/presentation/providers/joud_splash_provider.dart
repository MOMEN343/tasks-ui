import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/presentation/controllers/joud_splash_controller.dart';

final joudSplashProvider = NotifierProvider<JoudSplashController, bool>(
  JoudSplashController.new,
);
