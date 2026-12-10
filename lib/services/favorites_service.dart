import 'package:flutter/foundation.dart';

class FavoriteMeal {
  final String id;
  final String name;
  final String image;

  FavoriteMeal({
    required this.id,
    required this.name,
    required this.image,
  });
}

class FavoritesService extends ChangeNotifier {
  static final FavoritesService instance = FavoritesService._internal();
  FavoritesService._internal();

  final List<FavoriteMeal> _favorites = [];

  List<FavoriteMeal> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String mealId) {
    return _favorites.any((meal) => meal.id == mealId);
  }

  void toggleFavorite(FavoriteMeal meal) {
    if (isFavorite(meal.id)) {
      _favorites.removeWhere((item) => item.id == meal.id);
    } else {
      _favorites.add(meal);
    }
    notifyListeners();
  }
}
