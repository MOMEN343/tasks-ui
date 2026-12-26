import 'package:tasks_ui/features/joud/data/joud_home_models.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';

/// Temporary design data until a real data source exists.
class JoudHomeMockRepository {
  const JoudHomeMockRepository();
  JoudUser getUser() => const JoudUser(name: 'محمد علي إسماعيل', points: 800);

  JoudOrder getCurrentOrder() => const JoudOrder(
    number: 'PD-20241120046',
    dateTime: '02:45 PM  20-12-2025',
  );

  List<JoudKitchen> getKitchens() => const [
    JoudKitchen(name: 'نجدي', imagePath: JoudAssets.njdy),
    JoudKitchen(name: 'حجازي', imagePath: JoudAssets.hjazy),
    JoudKitchen(name: 'هندي', imagePath: JoudAssets.hindy),
    JoudKitchen(name: 'يمني', imagePath: JoudAssets.yamny),
  ];

  List<JoudChef> getTopChefs() => const [
    JoudChef(
      name: 'هيثم عياش',
      specialty: 'شرقي، عربي',
      badge: 'شيف محترف',
      rating: 5.0,
      reviewsCount: 200,
      imagePath: JoudAssets.hythamChef,
      dishName: 'سمك مشوي',
      dishCategory: 'وجبات شرقية',
      dishImagePath: JoudAssets.hythemDish,
    ),
    JoudChef(
      name: 'علي عياش',
      specialty: 'شرقي، عربي',
      badge: 'شيف محترف',
      rating: 5.0,
      reviewsCount: 200,
      imagePath: JoudAssets.aliChef,
      dishName: 'لحوم هندي',
      dishCategory: 'وجبات شرقية',
      dishImagePath: JoudAssets.aliDish,
    ),
  ];

  List<JoudDish> getBestDishes() => const [
    JoudDish(
      name: 'سمك مشوي',
      category: 'وجبات شرقية',
      description: 'سمك مشوي و محشوة على الطريقة المكسيكية',
      imagePath: JoudAssets.hythemDish,
      price: 100,
      distanceKm: 3.3,
      deliveryFee: 20,
    ),
    JoudDish(
      name: 'لحوم مشوي',
      category: 'وجبات شرقية',
      description: 'لحوم مشوي و محشوة على الطريقة المكسيكية',
      imagePath: JoudAssets.aliDish,
      price: 250,
      distanceKm: 3.3,
      deliveryFee: 25,
    ),
  ];

  List<JoudDish> getDiscountDishes() => const [
    JoudDish(
      name: 'سمك مشوي',
      category: 'وجبات شرقية',
      description: 'سمك مشوي و محشوة على الطريقة المكسيكية',
      imagePath: JoudAssets.discountDish1,
      price: 100,
      distanceKm: 3.3,
      deliveryFee: 20,
      oldPrice: 120,
      discountPercent: 25,
    ),
    JoudDish(
      name: 'سمك مشوي',
      category: 'وجبات شرقية',
      description: 'سمك مشوي و محشوة على الطريقة المكسيكية',
      imagePath: JoudAssets.discountDish2,
      price: 100,
      distanceKm: 3.3,
      deliveryFee: 20,
      oldPrice: 120,
      discountPercent: 25,
    ),
  ];
}
