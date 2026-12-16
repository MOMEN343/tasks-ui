import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/khayati/presentation/controllers/splash_controller.dart';

final splashProvider =
    NotifierProvider<SplashController, bool>(
  SplashController.new,
);