import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/screen/widgets/category_list.dart';
import 'package:foodies/features/home/screen/widgets/hotel_list.dart';

class HomeContent extends StatelessWidget {
  final HomeController controller;

  const HomeContent({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Scolors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 25),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomText(
                  'Find by category',
                  fontSize: 16,
                  color: Scolors.black,
                  fontWeight: FontWeight.bold,
                ),
                CustomButton(
                  text: 'See All',
                  type: ButtonType.text,
                  textColor: Scolors.orange,
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          CategoryList(controller: controller),

          const SizedBox(height: 20),

          HotelList(controller: controller),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
