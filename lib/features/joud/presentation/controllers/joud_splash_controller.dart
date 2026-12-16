import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/managers/app_durations.dart';

class JoudSplashController extends Notifier<bool> {
  Timer? _timer;

  @override
  bool build() {
    _timer = Timer(AppDurations.splashDuration, () {
      state = true;
    });

    ref.onDispose(() {
      _timer?.cancel();
    });

    return false;
  }
}
