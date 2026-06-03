import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/hotel_card.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/model/hotel_model.dart';
import 'package:get/get.dart';

class HotelList extends StatelessWidget {
  final HomeController controller;

  const HotelList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.hotels.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CustomText('No hotels found', fontSize: 18),
          ),
        );
      }

      return Column(
        children: controller.hotels.map((hotel) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: HotelCard(
              name: hotel.name,
              image: hotel.image,
              deliveryTime: hotel.deliveryTime,
              distance: hotel.distance,
              rating: hotel.rating,
              onTap: () => _handleHotelTap(hotel),
            ),
          );
        }).toList(),
      );
    });
  }

  void _handleHotelTap(HotelModel hotel) {
    final data = Get.find<DataService>();
    data.hname.value = hotel.name;
    data.hotelName.value = hotel.name;
    Get.toNamed(AppRoutes.menu, arguments: hotel);
  }
}
