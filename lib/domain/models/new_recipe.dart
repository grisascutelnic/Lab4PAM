class NewRecipe {
  final int id;

  // --- Din feed ---
  final String name;
  double rating;
  String time;            // <-- trebuie să fie modificabil!
  String image;
  String author;
  String authorImage;

  // --- Din /feed/details ---
  String reviews;
  String chefName;
  String chefImage;
  String chefLocation;
  String serves;
  String items;

  NewRecipe({
    required this.id,
    required this.name,
    required this.rating,
    required this.time,
    required this.image,
    required this.author,
    required this.authorImage,
    this.reviews = "",
    this.chefName = "",
    this.chefImage = "",
    this.chefLocation = "",
    this.serves = "",
    this.items = "",
  });

  factory NewRecipe.fromJson(Map<String, dynamic> json) {
    return NewRecipe(
      id: json['id'],
      name: json['name'],
      rating: (json['rating'] as num).toDouble(),
      time: json['time'],
      image: json['image'],
      author: json['author'],
      authorImage: json['author_image'],
    );
  }
}
