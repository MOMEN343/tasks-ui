import 'package:flutter/foundation.dart';

class JoudChefItem {
  const JoudChefItem({
    required this.name,
    required this.specialty,
    required this.badge,
    required this.rating,
    required this.imagePath,
    required this.dishName,
    required this.dishCategory,
    required this.dishImagePath,
    this.onPressed,
  });

  final String name;
  final String specialty;
  final String badge;
  final String rating;
  final String imagePath;
  final String dishName;
  final String dishCategory;
  final String dishImagePath;
  final VoidCallback? onPressed;
}
