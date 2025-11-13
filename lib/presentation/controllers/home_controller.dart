import 'package:get/get.dart';
import '../../data/feed_repository_impl.dart';
import '../../domain/models/recipe.dart';
import '../../domain/models/new_recipe.dart';

class HomeController extends GetxController {
  final FeedRepositoryImpl repository;

  HomeController({required this.repository});

  // RxList pentru actualizare automată în UI
  var recipes = <Recipe>[].obs;
  var newRecipes = <NewRecipe>[].obs;

  // Stare de încărcare
  var isLoading = true.obs;

  // Categorii și selecție pentru CategorySelector
  var categories = <String>[].obs;
  var selectedCategory = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFeed();
    loadCategories();
  }

  // Metodă pentru preluarea feed-ului
  Future<void> fetchFeed() async {
    try {
      isLoading.value = true;
      final result = await repository.getFeed();

      // Atribuim listele RxList pentru actualizare UI
      recipes.value = result['recipes'] as List<Recipe>;
      newRecipes.value = result['newRecipes'] as List<NewRecipe>;
    } catch (e) {
      print('Error fetching feed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Exemplu de încărcare categorii
  void loadCategories() {
    // Aici poți pune categorii reale sau să le iei din API
    categories.value = ['All', 'Vegan', 'Dessert', 'Breakfast', 'Dinner'];
  }
}
