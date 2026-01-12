import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe_app/constants/recipe_data.dart';
import 'package:recipe_app/models/recipe_model.dart';

class RecipeServices {
  Future<List<Recipe>> getRecipes()async{
    //!Case Sensitive
  final response=await http.get(Uri.parse('${RecipeData.baseUrl}/random?number=20&apiKey=${RecipeData.apiKey}'));
  if(response.statusCode==200){
    final data=jsonDecode(response.body);
    return (data['recipes'] as List).map((json)=>Recipe.fromJson(json)).toList();
  }throw Exception('Failed to load Recipes');
  }
  
}
