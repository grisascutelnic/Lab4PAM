import 'package:flutter/material.dart';
import '../domain/models/new_recipe.dart';
import '../presentation/screens/recipe_detail_page.dart';

String truncateTitle(String title, int maxLength) {
  if (title.length <= maxLength) return title;
  return title.substring(0, maxLength) + '...';
}

class NewRecipeCard extends StatelessWidget {
  final NewRecipe recipe;

  const NewRecipeCard({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 251;
    const double cardHeight = 95;
    const double imageSize = 80; // 👈 IMAGINE ROTUNDĂ 80PX, CA ÎN DESIGN

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RecipeDetailPage(recipe: recipe)),
        );
      },
      child: Container(
        width: cardWidth,
        height: cardHeight,
        margin: const EdgeInsets.only(bottom: 16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: cardWidth,
              height: cardHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 0)),
                ],
              ),
              padding: const EdgeInsets.only(left: 12, right: 8, top: 12, bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    truncateTitle(recipe.name, 17),
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey.shade600),
                  ),

                  // ⭐ stele
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        Icons.star,
                        size: 14,
                        color: index < recipe.rating ? Color(0xFFFFAD30) : Colors.grey.shade300,
                      );
                    }),
                  ),

                  Row(
                    children: [
                      // 👤 autor
                      Row(
                        children: [
                          ClipOval(
                            child: Image.network(
                              recipe.authorImage,
                              width: 20,
                              height: 20,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'By ${recipe.author}',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
                          ),
                        ],
                      ),

                      Spacer(),

                      // ⏱ timp
                      Row(
                        children: [
                          Image.asset('assets/images/time_icon.png', width: 17, height: 17),
                          SizedBox(width: 4),
                          Text(
                            recipe.time,
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔥 IMAGINEA ROTUNDĂ DIN DREAPTA
            Positioned(
              top: -imageSize / 2,
              right: -10,
              child: ClipOval(
                child: Image.network(
                  recipe.image,
                  width: imageSize,
                  height: imageSize,
                  fit: BoxFit.cover,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
