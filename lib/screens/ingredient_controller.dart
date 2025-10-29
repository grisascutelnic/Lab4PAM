import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/ingredient.dart';

class IngredientController extends GetxController {
  var ingredients = <Ingredient>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadIngredients();
  }

  Future<void> loadIngredients() async {
    try {
      isLoading(true);
      final String response = await rootBundle.loadString('lib/data/ingredients.json');
      final data = json.decode(response);
      ingredients.value = (data['ingredients'] as List)
          .map((e) => Ingredient.fromJson(e))
          .toList();
    } catch (e) {
      print("Error loading ingredients JSON: $e");
    } finally {
      isLoading(false);
    }
  }
}
