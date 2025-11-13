import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/models/new_recipe.dart';
import '../controllers/ingredient_controller.dart';
import '../../widgets/ingredient_item.dart';
import '../../widgets/ingredient_procedure_tab.dart';
import '../../widgets/profile_row.dart';
import '../../widgets/recipe_detail.dart';
import '../../widgets/serve_items_row.dart';

class RecipeDetailPage extends StatelessWidget {
  final NewRecipe recipe;

  RecipeDetailPage({required this.recipe, super.key});

  final IngredientController controller = Get.put(IngredientController());

  @override
  Widget build(BuildContext context) {
    controller.loadIngredients(recipe);

    return Scaffold(
      backgroundColor: Colors.white,   // 👈 VERY IMPORTANT
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ⬅ back button + menu icon
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back, size: 28),
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, size: 28),
                  ],
                ),

                const SizedBox(height: 16),

                // 🍔 imagine, rating, title, reviews
                RecipeDetail(recipe: recipe),

                const SizedBox(height: 12),

                // 👤 chef info
                ProfileRow(
                  profileImagePath: recipe.chefImage,
                  name: recipe.chefName,
                  location: recipe.chefLocation,
                ),

                const SizedBox(height: 20),

                // Ingredient / procedure tabs
                const IngredientProcedureTabs(),

                const SizedBox(height: 30),

                // 🧮 1 serve | 10 items (hardcoded items ok)
                ServeItemsRow(
                  serve: recipe.serves,
                  items: "10 Items",
                  iconPath: "assets/images/serve_icon.png",
                ),

                const SizedBox(height: 25),

                // INGREDIENTE DIN API
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Column(
                    children: controller.ingredients.map((ingredient) {
                      return IngredientItem(
                        imagePath: ingredient.imagePath,
                        title: ingredient.title,
                        quantity: ingredient.quantity,
                      );
                    }).toList(),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
