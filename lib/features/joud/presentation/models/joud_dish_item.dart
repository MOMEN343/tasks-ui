import 'package:flutter/foundation.dart';

class JoudDishItem {
  const JoudDishItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.distance,
    required this.deliveryFee,
    this.oldPrice,
    this.discount,
    this.onPressed,
  });

  final String name;
  final String category;
  final String description;
  final String imagePath;
  final String price;
  final String distance;
  final String deliveryFee;
  final String? oldPrice;
  final String? discount;
  final VoidCallback? onPressed;
}
