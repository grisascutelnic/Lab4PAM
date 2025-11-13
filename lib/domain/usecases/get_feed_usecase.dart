// domain/usecases/get_feed_usecase.dart
import '../../data/feed_repository.dart';
import '../models/recipe.dart';
import '../models/new_recipe.dart';

class GetFeedUseCase {
  final FeedRepository repository;

  GetFeedUseCase(this.repository);

  Future<Map<String, dynamic>> call() async {
    return await repository.getFeed();
  }
}
