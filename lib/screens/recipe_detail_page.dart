import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../models/ingredient.dart';
import '../widgets/ingredient_item.dart';
import '../widgets/ingredient_procedure_tab.dart';
import '../widgets/profile_row.dart';
import '../widgets/recipe_detail.dart';
import '../models/new_recipe.dart';
import '../widgets/serve_items_row.dart';
import 'ingredient_controller.dart';

class RecipeDetailPage extends StatelessWidget {
  final NewRecipe recipe;

  RecipeDetailPage({required this.recipe, super.key});

  final IngredientController controller = Get.put(IngredientController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30, top: 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back arrow & top icons
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back, color: Colors.black, size: 28),
                    ),
                    Spacer(),
                    Icon(Icons.more_horiz, color: Colors.black, size: 28),
                  ],
                ),
                SizedBox(height: 16),

                // Recipe details
                RecipeDetail(recipe: recipe),
                SizedBox(height: 12),
                ProfileRow(profileImagePath: 'assets/images/profile2.png'),
                SizedBox(height: 20),
                IngredientProcedureTabs(),
                SizedBox(height: 40),
                ServeItemsRow(
                  serve: '1 Serve',
                  items: '10 Items',
                  iconPath: 'assets/images/serve_icon.png',
                ),
                SizedBox(height: 25),

                // Lista ingredientelor din JSON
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
