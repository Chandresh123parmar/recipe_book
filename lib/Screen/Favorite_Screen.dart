import 'package:flutter/material.dart';
import '../Widgets/RecipeData.dart';
import 'Recipe_Card.dart';
import 'Recipe_Details_Screen.dart';

class FavoritesPage extends StatelessWidget {
  final Set<int> favorites;
  final Function(int) onToggleFavorite;
  final VoidCallback onBrowsePressed;

  const FavoritesPage({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onBrowsePressed,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteRecipes =
    RecipeData.recipes.where((r) => favorites.contains(r.id)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: favoriteRecipes.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey,
            ),
            const SizedBox(height: 24),
            Text(
              'No favorites yet',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Start adding recipes to your favorites',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onBrowsePressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Browse Recipes',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: favoriteRecipes.length,
        itemBuilder: (context, index) {
          final recipe = favoriteRecipes[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: RecipeCard(
              recipe: recipe,
              isFavorite: true,
              onToggleFavorite: () => onToggleFavorite(recipe.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailsPage(
                      recipe: recipe,
                      isFavorite: true,
                      onToggleFavorite: () => onToggleFavorite(recipe.id),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
