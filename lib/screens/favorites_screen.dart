import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final MealApi api;
  final FavoritesStorage storage;
  final VoidCallback onFavoritesChanged;

  const FavoritesScreen({
    super.key,
    required this.api,
    required this.storage,
    required this.onFavoritesChanged,
  });

  @override
  State<FavoritesScreen> createState() => FavoritesScreenState();
}

class FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    reloadFavorites();
  }

  Future<void> reloadFavorites() async {
    setState(() {
      _isLoading = true;
    });
    final items = await widget.storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = items;
      _isLoading = false;
    });
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MealDetailScreen(
          mealId: meal.id,
          initialMeal: meal,
          api: widget.api,
          onFavoritesChanged: () {
            reloadFavorites();
            widget.onFavoritesChanged();
          },
        ),
      ),
    );
    await reloadFavorites();
    widget.onFavoritesChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Favorites')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_favorites.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No favorite meals yet. Tap the heart icon on any recipe to save it.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final meal = _favorites[index];
        return MealCard(
          meal: meal,
          onTap: () => _openMeal(meal),
          trailing: const Icon(Icons.favorite, color: Colors.redAccent),
        );
      },
    );
  }
}
