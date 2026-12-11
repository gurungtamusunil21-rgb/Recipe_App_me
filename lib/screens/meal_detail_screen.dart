import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final Meal? initialMeal;
  final MealApi api;
  final VoidCallback? onFavoritesChanged;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    this.initialMeal,
    required this.api,
    this.onFavoritesChanged,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final FavoritesStorage _favoritesStorage = FavoritesStorage();
  Meal? _meal;
  bool _isLoading = true;
  bool _isFavorite = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _meal = widget.initialMeal;
    _loadDetailAndFavoriteStatus();
  }

  Future<void> _loadDetailAndFavoriteStatus() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final favStatus = await _favoritesStorage.isFavorite(widget.mealId);
      final detail = await widget.api.fetchMealDetail(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = detail;
        _isFavorite = favStatus;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final currentMeal = _meal;
    if (currentMeal == null) return;

    final updatedList = await _favoritesStorage.toggleFavorite(currentMeal);
    if (!mounted) return;
    final nowFavorite = updatedList.any((m) => m.id == currentMeal.id);
    setState(() {
      _isFavorite = nowFavorite;
    });
    widget.onFavoritesChanged?.call();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          nowFavorite
              ? 'Saved "${currentMeal.name}" to Favorites.'
              : 'Removed "${currentMeal.name}" from Favorites.',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleText = _meal?.name ?? 'Recipe Detail';

    return Scaffold(
      appBar: AppBar(
        title: Text(titleText),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
            color: _isFavorite ? Colors.redAccent : null,
            tooltip: _isFavorite ? 'Remove from Favorites' : 'Add to Favorites',
            onPressed: _meal == null ? null : _toggleFavorite,
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null || _meal == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              Text(
                _errorMessage ?? 'Unable to load meal details.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _loadDetailAndFavoriteStatus,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final meal = _meal!;
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            meal.thumbnail,
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: double.infinity,
              height: 240,
              color: theme.colorScheme.surfaceContainerHighest,
              alignment: Alignment.center,
              child: const Icon(Icons.restaurant_menu, size: 48),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (meal.category.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(meal.category),
                      ),
                    if (meal.area.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Ingredients',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                if (meal.ingredients.isEmpty)
                  const Text('No ingredient list available.')
                else
                  ...meal.ingredients.map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('•  '),
                          Expanded(child: Text(item)),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                Text(
                  'Instructions',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  meal.instructions.isNotEmpty
                      ? meal.instructions
                      : 'No cooking instructions available.',
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
