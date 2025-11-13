abstract class FeedRepository {
  Future<Map<String, dynamic>> getFeed();

  Future<Map<String, dynamic>> getRecipeDetails(int id);
}
