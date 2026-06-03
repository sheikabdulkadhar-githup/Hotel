import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/category_card.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/model/category_model.dart';
import 'package:get/get.dart';

class CategoryList extends StatelessWidget {
  final HomeController controller;

  const CategoryList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.categories.isEmpty) {
        return const SizedBox.shrink();
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          height: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Scolors.background,
            border: Border.all(color: Scolors.black.withOpacity(0.3), width: 1),
            boxShadow: [
              BoxShadow(
                blurStyle: BlurStyle.solid,
                spreadRadius: 2,
                color: Scolors.black.withOpacity(0.3),
              ),
            ],
          ),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.antiAlias,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 15),
                child: CategoryCard(
                  name: category.name,
                  image: category.image,
                  onTap: () => _handleCategoryTap(category),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  void _handleCategoryTap(CategoryModel category) {
    Get.snackbar(
      'Category Selected',
      category.name,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Scolors.orange,
      colorText: Scolors.white,
    );
  }
}
