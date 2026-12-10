import 'package:flutter/material.dart';

import '../models/meal_detail.dart';
import '../services/favorites_service.dart';
import '../services/meal_api.dart';

class RecipeDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName;

  const RecipeDetailScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final MealApi api = MealApi();
  late Future<MealDetail> mealDetailFuture;

  @override
  void initState() {
    super.initState();
    mealDetailFuture = api.fetchMealDetail(widget.mealId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealName),
        actions: [
          AnimatedBuilder(
            animation: FavoritesService.instance,
            builder: (context, _) {
              final isSaved =
                  FavoritesService.instance.isFavorite(widget.mealId);
              return IconButton(
                icon: Icon(
                  isSaved ? Icons.favorite : Icons.favorite_border,
                  color: isSaved ? Colors.red : null,
                ),
                onPressed: () async {
                  final recipe = await mealDetailFuture;
                  FavoritesService.instance.toggleFavorite(
                    FavoriteMeal(
                      id: recipe.id,
                      name: recipe.name,
                      image: recipe.image,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<MealDetail>(
        future: mealDetailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Could not load recipe details.'),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        mealDetailFuture = api.fetchMealDetail(widget.mealId);
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final recipe = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    recipe.image,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                      height: 240,
                      child: Center(child: Icon(Icons.restaurant, size: 60)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  recipe.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    if (recipe.category.isNotEmpty)
                      Chip(label: Text(recipe.category)),
                    if (recipe.area.isNotEmpty)
                      Chip(label: Text(recipe.area)),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Ingredients',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: recipe.ingredients
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  const Icon(Icons.check_circle_outline,
                                      size: 18, color: Colors.green),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(item)),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Instructions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  recipe.instructions,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
