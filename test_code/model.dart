// model.dart
class Recipe {
  final int id;
  final String title;
  final List<dynamic> ingredients, instructions, mealType;
  final int? cookTime, prepTime, servings;
  final String difficulty, cuisine;
  final int? calories;
  final String imageUrl;
  final num rating;
  final int? reviewCount;

  Recipe({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.instructions,
    required this.mealType,
    required this.cookTime,
    required this.prepTime,
    required this.servings,
    required this.difficulty,
    required this.cuisine,
    required this.calories,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      title: json['name'],
      ingredients: json['ingredients'],
      instructions: json['instructions'],
      mealType: json['mealType'],
      cookTime: json['cookTimeMinutes'],
      prepTime: json['prepTimeMinutes'],
      servings: json['servings'],
      difficulty: json['difficulty'],
      cuisine: json['cuisine'],
      calories: json['caloriesPerServing'],
      imageUrl: json['image'],
      rating: json['rating'],
      reviewCount: json['reviewCount'],
    );
  }
}
