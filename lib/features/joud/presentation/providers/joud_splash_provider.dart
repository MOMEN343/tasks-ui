import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/controllers/splash_controller.dart';

final joudSplashProvider = NotifierProvider<SplashController, bool>(
  SplashController.new,
);
