import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_durations.dart';

class SplashController extends Notifier<bool> {
  Timer? _timer;

  @override
  bool build() {
    _timer = Timer(
      KhayatiDurations.splashDuration,
      () {
        state = true;
      },
    );

    ref.onDispose(() {
      _timer?.cancel();
    });

    return false;
  }
}