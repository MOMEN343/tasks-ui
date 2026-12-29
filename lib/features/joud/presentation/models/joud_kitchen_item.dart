import 'package:flutter/foundation.dart';

class JoudKitchenItem {
  const JoudKitchenItem({
    required this.name,
    required this.imagePath,
    this.onPressed,
  });

  final String name;
  final String imagePath;
  final VoidCallback? onPressed;
}
