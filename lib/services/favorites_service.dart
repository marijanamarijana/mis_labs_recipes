import '../models/meal_model.dart';

class FavoritesService {
  static final FavoritesService _instance = FavoritesService._internal();

  factory FavoritesService() => _instance;

  FavoritesService._internal();

  final List<Meal> _favorites = [];

  List<Meal> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(Meal meal) {
    return _favorites.any((m) => m.id == meal.id);
  }

  void addFavorite(Meal meal) {
    if (!isFavorite(meal)) {
      _favorites.add(meal);
    }
  }

  void removeFavorite(Meal meal) {
    _favorites.removeWhere((m) => m.id == meal.id);
  }

  void toggleFavorite(Meal meal) {
    if (isFavorite(meal)) {
      removeFavorite(meal);
    } else {
      addFavorite(meal);
    }
  }
}
