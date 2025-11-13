import 'package:flutter/material.dart';
import '../domain/models/new_recipe.dart';
import '../domain/models/recipe.dart';
import '../domain/usecases/get_recipe_Details.dart';
import '../presentation/screens/recipe_detail_page.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 150;
    const double greyContainerHeight = 176;
    const double imageSize = 110; // 👈 IMAGINE MICĂ ROTUNDĂ DE 110PX
    final double cardHeight = greyContainerHeight + imageSize / 2;

    return GestureDetector(
      onTap: () {
        final newRecipeEquivalent = NewRecipe(
          id: recipe.id,
          name: recipe.title,
          image: recipe.image,
          authorImage: 'assets/images/profile1.png',
          author: recipe.author,
          rating: recipe.rating,
          time: '${recipe.time} mins',
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecipeDetailPage(recipe: newRecipeEquivalent),
          ),
        );
      },
      child: Container(
        width: cardWidth,
        height: cardHeight,
        margin: const EdgeInsets.only(right: 16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              bottom: 0,
              child: Container(
                width: cardWidth,
                height: greyContainerHeight,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.only(
                  top: imageSize / 2 + 8,
                  left: 12,
                  right: 12,
                  bottom: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      recipe.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Time', style: TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              '${recipe.time} Mins',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Image.asset('assets/images/save_icon.png', width: 24, height: 24),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // 🔥 IMAGINE ROTUNDĂ MICĂ (110px)
            Positioned(
              top: -55,
              left: (cardWidth - imageSize) / 2,
              child: Container(
                width: imageSize,
                height: imageSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(recipe.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            Positioned(
              top: -25,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE1B3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 13, color: Color(0xFFFFAD30)),
                    const SizedBox(width: 4),
                    Text(
                      recipe.rating.toStringAsFixed(1),
                      style: const TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
