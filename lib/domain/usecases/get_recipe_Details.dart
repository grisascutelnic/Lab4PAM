// domain/usecases/get_recipe_details_usecase.dart
import '../../data/feed_repository.dart';
import '../models/ingredient.dart';

class GetRecipeDetailsUseCase {
  final FeedRepository repository;

  GetRecipeDetailsUseCase(this.repository);

  Future<List<Ingredient>> call(int id) async {
    return await repository.getRecipeDetails(id);
  }
}
