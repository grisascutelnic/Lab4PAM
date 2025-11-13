
import '../domain/models/ingredient.dart';

abstract class FeedRepository {
  Future<Map<String, dynamic>> getFeed(); // returnează 'recipes' și 'new_recipes'
  Future<List<Ingredient>> getRecipeDetails(int id);
}
