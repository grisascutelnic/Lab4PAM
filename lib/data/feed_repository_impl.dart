import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/models/recipe.dart';
import '../../domain/models/new_recipe.dart';
import '../../domain/models/ingredient.dart';
import 'feed_repository.dart';

class FeedRepositoryImpl implements FeedRepository {
  final String feedUrl = 'https://test-api-jlbn.onrender.com/v2/feed';
  final String feedDetailsUrl = 'https://test-api-jlbn.onrender.com/v2/feed/details';

  @override
  Future<Map<String, dynamic>> getFeed() async {
    final response = await http.get(Uri.parse(feedUrl));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final recipes = (data['recipes'] as List)
          .map((e) => Recipe.fromJson(e))
          .toList();

      final newRecipes = (data['new_recipes'] as List)
          .map((e) => NewRecipe.fromJson(e))
          .toList();

      return {
        'recipes': recipes,
        'newRecipes': newRecipes,
      };
    } else {
      throw Exception('Failed to load feed');
    }
  }

  @override
  Future<List<Ingredient>> getRecipeDetails(int id) async {
    final response = await http.get(Uri.parse(feedDetailsUrl));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['ingredients'] as List)
          .map((e) => Ingredient.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load recipe details');
    }
  }
}
