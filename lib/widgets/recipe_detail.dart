import 'package:flutter/material.dart';
import '../../domain/models/new_recipe.dart';

class RecipeDetail extends StatelessWidget {
  final NewRecipe recipe;

  const RecipeDetail({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 365,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Image.network(
                      recipe.image,
                      width: 365,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      width: 365,
                      height: 150,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withOpacity(0.0),
                            Colors.black.withOpacity(0.5),
                            Colors.black.withOpacity(0.9),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Rating
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE1B3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star, size: 13, color: Color(0xFFFFAD30)),
                      SizedBox(width: 4),
                      Text(
                        recipe.rating.toString(),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Timp + Save
              Positioned(
                bottom: 8,
                right: 8,
                child: Row(
                  children: [
                    Icon(Icons.watch_later_outlined,
                        size: 17, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      recipe.time,
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.bookmark_border,
                        size: 22, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          // Titlu + Reviews
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 0.7 * 315,
                child: Text(
                  recipe.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // 🔥 AICI — Reviews reale din API
              Text(
                recipe.reviews.isNotEmpty
                    ? "(${recipe.reviews})"
                    : "(No reviews)",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
