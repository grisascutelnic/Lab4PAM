import 'package:get/get.dart';
import '../../domain/models/ingredient.dart';
import '../../domain/usecases/get_recipe_Details.dart';

class IngredientController extends GetxController {
  final GetRecipeDetailsUseCase getRecipeDetailsUseCase;
  final int recipeId;

  IngredientController({required this.getRecipeDetailsUseCase, required this.recipeId});

  var isLoading = true.obs;
  var ingredients = <Ingredient>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchIngredients();
  }

  void fetchIngredients() async {
    try {
      isLoading.value = true;
      ingredients.value = await getRecipeDetailsUseCase(recipeId);
    } finally {
      isLoading.value = false;
    }
  }
}
