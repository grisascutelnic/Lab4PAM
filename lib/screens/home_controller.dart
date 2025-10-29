import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/recipe.dart';
import '../models/new_recipe.dart';

class HomeController extends GetxController {
  var categories = <String>[].obs;
  var selectedCategory = 0.obs;
  var recipes = <Recipe>[].obs;
  var newRecipes = <NewRecipe>[].obs;
  var isLoading = true.obs;

  void selectCategory(int index) {
    selectedCategory.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading(true);
      final String response = await rootBundle.loadString('lib/data/recipes.json');
      final data = json.decode(response);

      categories.value = List<String>.from(data['categories']);
      recipes.value = (data['recipes'] as List).map((e) => Recipe.fromJson(e)).toList();
      newRecipes.value = (data['new_recipes'] as List).map((e) => NewRecipe.fromJson(e)).toList();
    } catch (e) {
      print("Error loading JSON: $e");
    } finally {
      isLoading(false);
    }
  }
}
