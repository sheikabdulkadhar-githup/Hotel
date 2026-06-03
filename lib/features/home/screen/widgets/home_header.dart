import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/screen/widgets/home_top_section.dart';
import 'package:get/get.dart';

class HomeHeader extends StatelessWidget {
  final HomeController controller;

  const HomeHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Container(
      height: h * 0.4,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("images/homepgtop.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: h * 0.08, left: 20, child: const HomeTopSection()),

          Positioned(
            top: h * 0.17,
            left: 20,
            right: 20,
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.restaurant, color: Scolors.white, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: CustomText(
                    "Provide the best food for you",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Scolors.white,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: h * 0.09,
            right: 70,
            child: CustomInkWell(
              onTap: () {
                Get.toNamed(AppRoutes.search);
              },
              borderRadius: BorderRadius.circular(20),
              child: const CircleAvatar(
                backgroundColor: Scolors.white,
                radius: 20,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: Scolors.orange,
                  child: Icon(Icons.search, size: 18, color: Scolors.white),
                ),
              ),
            ),
          ),

          // Circular Notification Button
          Positioned(
            top: h * 0.09,
            right: 20,
            child: CustomInkWell(
              onTap: () {
                Get.snackbar(
                  'Notifications',
                  'No new notifications',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Scolors.orange,
                  colorText: Scolors.white,
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: const CircleAvatar(
                backgroundColor: Scolors.white,
                radius: 20,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: Scolors.orange,
                  child: Icon(
                    Icons.notifications_none,
                    size: 18,
                    color: Scolors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
