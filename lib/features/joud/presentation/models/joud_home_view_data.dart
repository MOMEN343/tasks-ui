import 'package:flutter/widgets.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_chef_item.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_dish_item.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_kitchen_item.dart';

class JoudHomeViewData {
  const JoudHomeViewData({
    required this.kitchens,
    required this.chefs,
    required this.bestDishes,
    required this.discountDishes,
    required this.userName,
    required this.pointsText,
    required this.orderNumber,
    required this.orderDateTime,
    this.profileImage,
  });

  final List<JoudKitchenItem> kitchens;
  final List<JoudChefItem> chefs;
  final List<JoudDishItem> bestDishes;
  final List<JoudDishItem> discountDishes;
  final String userName;
  final String pointsText;
  final String orderNumber;
  final String orderDateTime;
  final ImageProvider? profileImage;
}
