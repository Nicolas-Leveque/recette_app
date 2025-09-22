class Meal {
  final String id;
  final String title;
  final String imageUrl;
  final String prepTime;
  final int servings;
  final List<String> ingredients;
  final double rating;

  const Meal({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.prepTime,
    required this.servings,
    required this.ingredients,
    required this.rating,
  });

  factory Meal.fromMealDb(Map<String, dynamic> json) {
    final List<String> ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final String? ing = (json['strIngredient$i'] as String?)?.trim();
      if (ing != null && ing.isNotEmpty) {
        ingredients.add(ing);
      }
    }
    return Meal(
      id: (json['idMeal'] ?? '').toString(),
      title: (json['strMeal'] ?? 'Sans titre') as String,
      imageUrl: (json['strMealThumb'] ?? '') as String,
      prepTime: '—',
      servings: 1,
      ingredients: ingredients,
      rating: 4.5,
    );
  }
}
