class Recipe {
  final int id;
  final String title;
  final String image;
  final int time;
  final double rating;
  final String author;

  Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.time,
    required this.rating,
    required this.author,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final timeStr = json['time'] ?? '0 mins';
    final timeValue = int.tryParse(timeStr.toString().split(' ')[0]) ?? 0;

    return Recipe(
      id: json['id'] ?? 0,
      title: json['name'] ?? 'Unknown',
      image: json['image'] ?? 'https://via.placeholder.com/150',
      time: timeValue,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      author: json['author'] ?? 'Unknown',
    );
  }
}