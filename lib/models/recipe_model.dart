class Recipe{
  int? id;
  String title;
  String imageUrl;
  int cookTime;
  int servings;
  String difficulty;
  double rating;
  List<String> ingredients;
  List<String> instructions;
  String category;

  Recipe({
    this.id,
    required this.title,
    required this.imageUrl,
    required this.cookTime,
    required this.servings,
    required this.difficulty,
    required this.rating,
    required this.ingredients,
    required this.instructions,
    required this.category
  });

  Map<String,dynamic>toJson(){
    return{
      'title': title,
      'imageUrl': imageUrl,
      'cookTime': cookTime,
      'servings': servings,
      'difficulty': difficulty,
      'rating': rating,
      'category': category,
      'ingredients': ingredients,
      'instructions': instructions,
    };
  }

  factory Recipe.fromJson(Map<String, dynamic> json) {
    // Extract ingredients from extendedIngredients
    List<String> ingredientsList = [];
    if (json['extendedIngredients'] != null) {
      ingredientsList = (json['extendedIngredients'] as List)
          .map((ingredient) => ingredient['original']?.toString() ?? '')
          .where((ingredient) => ingredient.isNotEmpty)
          .toList();
    }

    // If no ingredients found, add a default
    if (ingredientsList.isEmpty) {
      ingredientsList = ['Ingredients not available'];
    }

    // Extract instructions from analyzedInstructions
    List<String> instructionsList = [];
    if (json['analyzedInstructions'] != null && 
        (json['analyzedInstructions'] as List).isNotEmpty) {
      var steps = json['analyzedInstructions'][0]['steps'] as List;
      instructionsList = steps
          .map((step) => "${step['number']}. ${step['step']?.toString() ?? ''}")
          .where((step) => step.isNotEmpty)
          .toList();
    } else if (json['instructions'] != null && 
               json['instructions'].toString().trim().isNotEmpty) {
      // Fallback to instructions field if analyzedInstructions is empty
      instructionsList = [json['instructions'].toString()];
    }

    // If no instructions found, add a default
    if (instructionsList.isEmpty) {
      instructionsList = ['Instructions not available'];
    }

    // Determine difficulty based on readyInMinutes
    int cookTime = json['readyInMinutes'] ?? 30;
    String difficulty = 'easy';
    if (cookTime > 60) {
      difficulty = 'hard';
    } else if (cookTime > 30) {
      difficulty = 'medium';
    }

    // Get category from dishTypes
    String category = 'other';
    if (json['dishTypes'] != null && (json['dishTypes'] as List).isNotEmpty) {
      category = (json['dishTypes'][0] as String).toLowerCase();
    }

    // Calculate rating (convert spoonacularScore from 0-100 to 0-5)
    double rating = 0.0;
    if (json['spoonacularScore'] != null) {
      double scoreRating = (json['spoonacularScore'] as num).toDouble() / 20.0;
      rating = double.parse(scoreRating.toStringAsFixed(1));
    } else {
      rating = 3.5; // Default rating
    }

    return Recipe(
      id: json['id'],
      title: json['title'] ?? 'Unknown Recipe',
      imageUrl: json['image'] ?? 'https://unsplash.com/photos/freshly-baked-delicious-pizza-on-wooden-table-original-italian-food-background-pizza-concept-gi2aexB9X3Y',
      cookTime: cookTime,
      servings: json['servings'] ?? 1,
      difficulty: difficulty,
      rating: rating,
      category: category,
      ingredients: ingredientsList,
      instructions: instructionsList,
    );
    }
}