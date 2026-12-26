import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/data/joud_home_models.dart';
import 'package:tasks_ui/features/joud/presentation/providers/joud_home_provider.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_chefs.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_dishes.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_kitchens.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';
import 'package:tasks_ui/features/joud/presentation/screens/joud_home_screen.dart';

class JoudHomePage extends ConsumerWidget {
  const JoudHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(joudHomeRepositoryProvider);

    return JoudHomeScreen(
      kitchens: [
        for (final kitchen in repository.getKitchens())
          JoudKitchenItem(name: kitchen.name, imagePath: kitchen.imagePath),
      ],
      chefs: [
        for (final chef in repository.getTopChefs())
          JoudChefItem(
            name: chef.name,
            specialty: chef.specialty,
            badge: chef.badge,
            rating: JoudStrings.rating(chef.rating, chef.reviewsCount),
            imagePath: chef.imagePath,
            dishName: chef.dishName,
            dishCategory: chef.dishCategory,
            dishImagePath: chef.dishImagePath,
          ),
      ],
      bestDishes: repository.getBestDishes().map(_toDishItem).toList(),
      discountDishes: repository.getDiscountDishes().map(_toDishItem).toList(),
      userName: repository.getUser().name,
      pointsText: JoudStrings.pointsBadge(repository.getUser().points),
      readyDescription: JoudStrings.readyDishesDescription,
      customDescription: JoudStrings.customOrderDescription,
      readyActionLabel: JoudStrings.readyDishesAction,
      customActionLabel: JoudStrings.customOrderAction,
      orderNumber: repository.getCurrentOrder().number,
      orderDateTime: repository.getCurrentOrder().dateTime,
    );
  }

  JoudDishItem _toDishItem(JoudDish dish) {
    final oldPrice = dish.oldPrice;
    final percent = dish.discountPercent;

    return JoudDishItem(
      name: dish.name,
      category: dish.category,
      description: dish.description,
      imagePath: dish.imagePath,
      price: JoudStrings.price(dish.price),
      distance: JoudStrings.distance(dish.distanceKm),
      deliveryFee: JoudStrings.price(dish.deliveryFee),
      oldPrice: oldPrice == null ? null : JoudStrings.price(oldPrice),
      discount: percent == null ? null : JoudStrings.discount(percent),
    );
  }
}
