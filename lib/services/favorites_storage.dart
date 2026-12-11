import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _storageKey = 'saved_favorite_meals_v1';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedList = prefs.getStringList(_storageKey) ?? <String>[];
    final meals = <Meal>[];

    for (final item in encodedList) {
      try {
        meals.add(Meal.fromEncodedJson(item));
      } catch (_) {
        // Skip malformed entries safely instead of crashing.
      }
    }
    return meals;
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await loadFavorites();
    return favorites.any((m) => m.id == mealId);
  }

  Future<List<Meal>> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await loadFavorites();
    final existsIndex = current.indexWhere((m) => m.id == meal.id);

    if (existsIndex >= 0) {
      current.removeAt(existsIndex);
    } else {
      current.insert(0, meal);
    }

    final encoded = current.map((m) => m.toEncodedJson()).toList();
    await prefs.setStringList(_storageKey, encoded);
    return current;
  }
}
