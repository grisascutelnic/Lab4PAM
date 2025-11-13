import '../../data/feed_repository.dart';
import '../models/ingredient.dart';

class GetRecipeDetailsUseCase {
  final FeedRepository repository;

  GetRecipeDetailsUseCase(this.repository);

  Future<Map<String, dynamic>> call(int id) async {
    return await repository.getRecipeDetails(id);
  }
}
