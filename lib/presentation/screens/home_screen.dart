import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/feed_repository_impl.dart';
import '../../widgets/category_selector.dart';
import '../../widgets/new_recipe_card.dart';
import '../../widgets/recipe_card.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/top_bar.dart';
import '../controllers/home_controller.dart';


class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(
    HomeController(repository: FeedRepositoryImpl()),
  );


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30, top: 40),
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(),
                SizedBox(height: 40),
                CustomSearchBar(),
                SizedBox(height: 20),
                CategorySelector(),
                SizedBox(height: 20),
                SizedBox(
                  height: 226,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    padding: EdgeInsets.only(top: 50),
                    itemCount: controller.recipes.length,
                    itemBuilder: (context, index) {
                      return RecipeCard(recipe: controller.recipes[index]);
                    },
                  ),
                ),
                SizedBox(height: 20),
                Text('New Recipes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 40),
                SizedBox(
                  height: 95 + 60 / 2,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    itemCount: controller.newRecipes.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: NewRecipeCard(recipe: controller.newRecipes[index]),
                      );
                    },
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
