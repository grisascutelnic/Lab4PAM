// recipe.dart
class Recipe {
  final String title;
  final String image;
  final int time;
  final double rating;
  final String author;

  Recipe({
    required this.title,
    required this.image,
    required this.time,
    required this.rating,
    required this.author,
  });

  // conversia datelor brute JSON în obiecte de tip Dart
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      title: json['title'],
      image: json['image'],
      time: json['time'],
      rating: (json['rating'] as num).toDouble(),
      author: json['author'],
    );
  }
}
