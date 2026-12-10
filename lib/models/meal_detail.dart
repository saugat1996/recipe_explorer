class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String image;
  final List<String> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.image,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    List<String> extractedIngredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        final formattedMeasure = (measure != null && measure.toString().trim().isNotEmpty)
            ? '${measure.toString().trim()} '
            : '';
        extractedIngredients.add('$formattedMeasure${ingredient.toString().trim()}');
      }
    }

    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      image: json['strMealThumb'] ?? '',
      ingredients: extractedIngredients,
    );
  }
}
