import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/models/new_recipe.dart';
import '../../domain/models/recipe.dart';
import '../../domain/models/ingredient.dart';
import 'feed_repository.dart';

class FeedRepositoryImpl implements FeedRepository {
  final String feedUrl = 'https://test-api-jlbn.onrender.com/v2/feed';
  final String detailsUrl = 'https://test-api-jlbn.onrender.com/v2/feed/details';

  @override
  Future<Map<String, dynamic>> getFeed() async {
    final response = await http.get(Uri.parse(feedUrl));

    if (response.statusCode != 200) {
      throw Exception("Failed to load feed");
    }

    final data = json.decode(response.body);

    return {
      "recipes": (data["recipes"] as List)
          .map((e) => Recipe.fromJson(e))
          .toList(),
      "newRecipes": (data["new_recipes"] as List)
          .map((e) => NewRecipe.fromJson(e))
          .toList(),
    };
  }

  @override
  Future<Map<String, dynamic>> getRecipeDetails(int id) async {
    final response = await http.get(Uri.parse(detailsUrl));

    if (response.statusCode != 200) {
      throw Exception("Failed to load recipe details");
    }

    return json.decode(response.body);
  }
}
