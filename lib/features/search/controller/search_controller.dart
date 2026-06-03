import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodies/features/home/model/hotel_model.dart';
import 'package:foodies/features/search/repository/search_repository.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  final SearchRepository repository;

  SearchController({required this.repository});

  final isLoading = false.obs;
  final searchController = TextEditingController();

  final allHotels = <HotelModel>[].obs;
  final filteredHotels = <HotelModel>[].obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadHotels();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> loadHotels() async {
    try {
      isLoading.value = true;
      final jsonString = await rootBundle.loadString('data/hotels.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      final list = jsonList.map((item) {
        return HotelModel(
          id: item['id'].toString(),
          name: item['name'] as String,
          image: item['image'] as String,
          address: '${item['distance']} away',
          deliveryTime: item['deliveryTime'] as String,
          distance: double.parse(
            item['distance'].toString().replaceAll(' miles', ''),
          ),
          rating: (item['rating'] as num).toDouble(),
          reviewCount: (item['ratingCount'] as num).toDouble(),
          cuisines: const ['Fast Food', 'Indian'],
          isPopular: item['rating'] >= 4.0,
          isOpen: true,
          deliveryCharge: 37.0,
        );
      }).toList();
      allHotels.value = list;
      filteredHotels.value = list;
    } catch (e) {
      debugPrint('Error loading hotels in SearchController: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void performSearch(String query) {
    searchQuery.value = query;
    if (query.trim().isEmpty) {
      filteredHotels.value = allHotels;
      return;
    }

    filteredHotels.value = allHotels
        .where(
          (hotel) => hotel.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
