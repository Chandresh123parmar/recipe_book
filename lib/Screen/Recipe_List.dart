import 'package:flutter/material.dart';
import '../Widgets/RecipeData.dart';
import 'Recipe_Card.dart';
import 'Recipe_Details_Screen.dart';

class RecipeListPage extends StatelessWidget {
  final Set<int> favorites;
  final Function(int) onToggleFavorite;

  const RecipeListPage({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Recipes'),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: RecipeData.recipes.length,
        itemBuilder: (context, index) {
          final recipe = RecipeData.recipes[index];
          final isFavorite = favorites.contains(recipe.id);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: RecipeCard(
              recipe: recipe,
              isFavorite: isFavorite,
              onToggleFavorite: () => onToggleFavorite(recipe.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailsPage(
                      recipe: recipe,
                      isFavorite: isFavorite,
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