import 'dart:convert';

class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  /// Parses full meal objects from lookup.php or search.php.
  factory Meal.fromJson(Map<String, dynamic> json) {
    final parsedIngredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final rawName = json['strIngredient$i'];
      final rawMeasure = json['strMeasure$i'];
      final ingredientName = rawName?.toString().trim() ?? '';
      final measureText = rawMeasure?.toString().trim() ?? '';

      if (ingredientName.isNotEmpty) {
        parsedIngredients.add(
          measureText.isNotEmpty
              ? '$measureText $ingredientName'
              : ingredientName,
        );
      }
    }

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: parsedIngredients,
    );
  }

  /// Parses summary meal objects from filter.php (idMeal, strMeal, strMealThumb).
  factory Meal.fromSummaryJson(Map<String, dynamic> json) {
    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'ingredients': ingredients,
    };
  }

  factory Meal.fromStoredJson(Map<String, dynamic> json) {
    final rawIngredients = json['ingredients'];
    final storedIngredients = rawIngredients is List
        ? rawIngredients.map((e) => e.toString()).toList()
        : <String>[];

    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      thumbnail: (json['strMealThumb'] ?? '').toString(),
      category: (json['strCategory'] ?? '').toString(),
      area: (json['strArea'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      ingredients: storedIngredients,
    );
  }

  String toEncodedJson() => jsonEncode(toMap());

  factory Meal.fromEncodedJson(String source) =>
      Meal.fromStoredJson(jsonDecode(source) as Map<String, dynamic>);
}
