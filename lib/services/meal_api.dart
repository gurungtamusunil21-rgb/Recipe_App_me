import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../data/nepali_recipes_data.dart';
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static const Duration _timeout = Duration(seconds: 12);

  Future<Map<String, dynamic>> _getJson(String pathWithQuery) async {
    try {
      final uri = Uri.parse('$baseUrl$pathWithQuery');
      final response = await http.get(uri).timeout(_timeout);

      if (response.statusCode != 200) {
        throw Exception('Server returned status ${response.statusCode}.');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw Exception('Unexpected response format from TheMealDB.');
      }
      return decoded;
    } on SocketException {
      throw Exception('No internet connection. Check your network and retry.');
    } on TimeoutException {
      throw Exception('Request timed out. Please try again.');
    } on FormatException {
      throw Exception('Invalid data received from TheMealDB.');
    }
  }

  /// Combines Nepali cultural categories (Newari, Sherpa, Gurung, Maithili,
  /// Thakali, Himalayan) with live categories from TheMealDB.
  Future<List<Category>> fetchCategories() async {
    final nepaliCategories = NepaliRecipesData.categoriesJson
        .map(Category.fromJson)
        .toList();

    final data = await _getJson('/categories.php');
    final rawList = data['categories'];
    final apiCategories = rawList is List
        ? rawList
              .whereType<Map<String, dynamic>>()
              .map(Category.fromJson)
              .toList()
        : <Category>[];

    return [...nepaliCategories, ...apiCategories];
  }

  /// Returns Nepali regional dishes if the category is a Nepali cultural group,
  /// otherwise fetches meals from TheMealDB filter.php endpoint.
  Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final nepaliMatches = NepaliRecipesData.mealsJson
        .where((m) => m['strCategory'] == categoryName)
        .map(Meal.fromJson)
        .toList();

    if (nepaliMatches.isNotEmpty) {
      return nepaliMatches;
    }

    final encoded = Uri.encodeQueryComponent(categoryName);
    final data = await _getJson('/filter.php?c=$encoded');
    final rawMeals = data['meals'];
    if (rawMeals == null || rawMeals is! List) {
      return [];
    }
    return rawMeals
        .whereType<Map<String, dynamic>>()
        .map(Meal.fromSummaryJson)
        .toList();
  }

  /// Looks up full recipe details from Nepali cultural data or TheMealDB lookup.php.
  Future<Meal> fetchMealDetail(String mealId) async {
    if (mealId.startsWith('np_')) {
      final found = NepaliRecipesData.mealsJson.firstWhere(
        (m) => m['idMeal'] == mealId,
        orElse: () => <String, String>{},
      );
      if (found.isEmpty) {
        throw Exception('Nepali recipe details could not be found.');
      }
      return Meal.fromJson(found);
    }

    final encoded = Uri.encodeQueryComponent(mealId);
    final data = await _getJson('/lookup.php?i=$encoded');
    final rawMeals = data['meals'];
    if (rawMeals == null || rawMeals is! List || rawMeals.isEmpty) {
      throw Exception('Recipe details could not be found.');
    }
    return Meal.fromJson(rawMeals.first as Map<String, dynamic>);
  }

  /// Searches both Nepali cultural recipes (by dish name, community, or region)
  /// and live TheMealDB recipes.
  Future<List<Meal>> searchMealsByName(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return [];
    }

    final lower = trimmed.toLowerCase();
    final nepaliResults = NepaliRecipesData.mealsJson
        .map(Meal.fromJson)
        .where(
          (meal) =>
              meal.name.toLowerCase().contains(lower) ||
              meal.category.toLowerCase().contains(lower) ||
              meal.area.toLowerCase().contains(lower),
        )
        .toList();

    final encoded = Uri.encodeQueryComponent(trimmed);
    final data = await _getJson('/search.php?s=$encoded');
    final rawMeals = data['meals'];
    final apiResults = rawMeals is List
        ? rawMeals.whereType<Map<String, dynamic>>().map(Meal.fromJson).toList()
        : <Meal>[];

    return [...nepaliResults, ...apiResults];
  }
}
