import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/data/joud_home_models.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_chef_item.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_dish_item.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_kitchen_item.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_home_view_data.dart';
import 'package:tasks_ui/features/joud/presentation/providers/joud_home_provider.dart';

class JoudHomeController extends Notifier<JoudHomeViewData> {
  @override
  JoudHomeViewData build() {
    final repository = ref.watch(joudHomeRepositoryProvider);

    return JoudHomeViewData(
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
