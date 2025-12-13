class Recipe {
  final int id;
  final String name;
  final String image;
  final String category;
  final String time;
  final int servings;
  final String difficulty;
  final List<String> ingredients;
  final List<String> instructions;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.time,
    required this.servings,
    required this.difficulty,
    required this.ingredients,
    required this.instructions,
  });
}