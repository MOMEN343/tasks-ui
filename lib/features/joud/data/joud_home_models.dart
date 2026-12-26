class JoudUser {
  const JoudUser({required this.name, required this.points});

  final String name;
  final int points;
}

class JoudOrder {
  const JoudOrder({required this.number, required this.dateTime});

  final String number;
  final String dateTime;
}

class JoudKitchen {
  const JoudKitchen({required this.name, required this.imagePath});

  final String name;
  final String imagePath;
}

class JoudChef {
  const JoudChef({
    required this.name,
    required this.specialty,
    required this.badge,
    required this.rating,
    required this.reviewsCount,
    required this.imagePath,
    required this.dishName,
    required this.dishCategory,
    required this.dishImagePath,
  });

  final String name;
  final String specialty;
  final String badge;
  final double rating;
  final int reviewsCount;
  final String imagePath;
  final String dishName;
  final String dishCategory;
  final String dishImagePath;
}

class JoudDish {
  const JoudDish({
    required this.name,
    required this.category,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.distanceKm,
    required this.deliveryFee,
    this.oldPrice,
    this.discountPercent,
  });

  final String name;
  final String category;
  final String description;
  final String imagePath;
  final double price;
  final double distanceKm;
  final double deliveryFee;
  final double? oldPrice;
  final int? discountPercent;
}
