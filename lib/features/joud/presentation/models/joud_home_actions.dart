import 'package:flutter/foundation.dart';

class JoudHomeActions {
  const JoudHomeActions({
    this.onDiscoverPressed,
    this.onMoreChefsPressed,
    this.onMoreDishesPressed,
    this.onMoreDiscountsPressed,
    this.onLocationPressed,
    this.onNotificationsPressed,
    this.onPointsPressed,
    this.onSearchChanged,
    this.onSearchPressed,
    this.onFilterPressed,
    this.onReadyPressed,
    this.onCustomPressed,
  });

  final VoidCallback? onDiscoverPressed;
  final VoidCallback? onMoreChefsPressed;
  final VoidCallback? onMoreDishesPressed;
  final VoidCallback? onMoreDiscountsPressed;
  final VoidCallback? onLocationPressed;
  final VoidCallback? onNotificationsPressed;
  final VoidCallback? onPointsPressed;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onFilterPressed;
  final VoidCallback? onReadyPressed;
  final VoidCallback? onCustomPressed;
}
