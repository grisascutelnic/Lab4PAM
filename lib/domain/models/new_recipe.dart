class NewRecipe {
  final int id;
  final String name;
  final String image;
  final String authorImage;
  final String author;
  final double rating;
  final String time;

  NewRecipe({
    required this.id,
    required this.name,
    required this.image,
    required this.authorImage,
    required this.author,
    required this.rating,
    required this.time,
  });

  factory NewRecipe.fromJson(Map<String, dynamic> json) {
    return NewRecipe(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      image: json['image'] ?? '',
      authorImage: json['author_image'] ?? '',
      author: json['author'] ?? 'Unknown',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      time: json['time'] ?? '0 mins',
    );
  }
}
