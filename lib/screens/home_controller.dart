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

  // aici se declara variabilele unde se va stoca obiectele rezultate din conversia JSON în model Dart
  // tranformă lista într-un observable (cand se modifica starea obictelor, atunci se actualizeaza si widgeturile)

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
      // se citește fișierul JSON sub formă de text brut
      final data = json.decode(response);
      // "decodarea" - se transformă textul JSON într-o structura nativă Dart)

      // se ia lista de recipes din JSON și fiecare element este tranformat în obiect Recipe (apeleaza fucntia din entitate)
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
