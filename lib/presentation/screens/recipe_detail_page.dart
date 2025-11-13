import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/models/new_recipe.dart';
import '../../domain/usecases/get_recipe_Details.dart';
import '../../data/feed_repository_impl.dart';
import '../controllers/ingredient_controller.dart';
import '../../widgets/ingredient_item.dart';
import '../../widgets/recipe_detail.dart';

class RecipeDetailPage extends StatelessWidget {
  final NewRecipe recipe;

  RecipeDetailPage({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    final IngredientController controller = Get.put(
      IngredientController(
        getRecipeDetailsUseCase: GetRecipeDetailsUseCase(FeedRepositoryImpl()),
        recipeId: recipe.id,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              RecipeDetail(recipe: recipe),
              SizedBox(height: 20),
              Obx(() {
                if (controller.isLoading.value) {
                  return CircularProgressIndicator();
                }
                return Column(
                  children: controller.ingredients.map((e) => IngredientItem(
                    imagePath: e.imagePath,
                    title: e.title,
                    quantity: e.quantity,
                  )).toList(),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
