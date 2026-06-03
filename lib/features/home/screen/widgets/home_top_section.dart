import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:get/get.dart';

class HomeTopSection extends StatelessWidget {
  const HomeTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(() {
      final city = controller.currentLocationName.value;
      if (city == null || city.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "Your Location",
            fontSize: 12,
            color: Scolors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.location_on,
                size: 16,
                color: Scolors.white,
              ),
              const SizedBox(width: 4),
              CustomText(
                city,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Scolors.white,
              ),
            ],
          ),
        ],
      );
    });
  }
}
