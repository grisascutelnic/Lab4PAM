import 'package:get/get.dart';
import '../../data/feed_repository.dart';
import '../../data/feed_repository_impl.dart';
import '../../domain/models/new_recipe.dart';
import '../../domain/models/ingredient.dart';

class IngredientController extends GetxController {
  var ingredients = <Ingredient>[].obs;
  var isLoading = true.obs;

  final FeedRepository repository = FeedRepositoryImpl();

  Future<void> loadIngredients(NewRecipe recipe) async {
    try {
      isLoading(true);

      // API returnează un MAP, nu o LISTĂ!
      final Map<String, dynamic> data =
      await repository.getRecipeDetails(recipe.id);

      // Extragem doar lista de ingrediente
      ingredients.value = (data["ingredients"] as List)
          .map((e) => Ingredient.fromJson(e))
          .toList();

    } catch (e) {
      print("Error loading ingredients: $e");
    } finally {
      isLoading(false);
    }
  }
}
