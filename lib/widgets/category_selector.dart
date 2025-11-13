import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../presentation/controllers/home_controller.dart';

class CategorySelector extends StatelessWidget {
  CategorySelector({super.key});

  final HomeController controller = Get.find<HomeController>();
  static const Color activeGreen = Color(0xFF129575);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.categories.isEmpty) {
        return const SizedBox(); // sau CircularProgressIndicator dacă vrei
      }

      return SizedBox(
        height: 35,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            final bool selected = controller.selectedCategory.value == index;

            return GestureDetector(
              onTap: () {
                controller.selectedCategory.value = index;
              },
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: selected ? activeGreen : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  controller.categories[index],
                  style: TextStyle(
                    color: selected ? Colors.white : activeGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
