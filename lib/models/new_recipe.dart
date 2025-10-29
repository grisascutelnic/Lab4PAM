class NewRecipe {
  final String title;
  final String recipeImage;
  final String userImage;
  final String userName;
  final double rating;
  final String time;

  NewRecipe({
    required this.title,
    required this.recipeImage,
    required this.userImage,
    required this.userName,
    required this.rating,
    required this.time,
  });

  factory NewRecipe.fromJson(Map<String, dynamic> json) {
    return NewRecipe(
      title: json['title'],
      recipeImage: json['recipeImage'],
      userImage: json['userImage'],
      userName: json['userName'],
      rating: (json['rating'] as num).toDouble(),
      time: json['time'],
    );
  }
}