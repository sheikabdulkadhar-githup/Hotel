library home_controller;

import 'package:flutter/material.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/services/permission_service.dart';
import 'package:foodies/features/home/model/category_model.dart';
import 'package:foodies/features/home/model/hotel_model.dart';
import 'package:foodies/features/home/repository/home_repository.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final HomeRepository repository;
  final DataService dataService;
  
  HomeController({
    required this.repository,
    required this.dataService,
  });
  
  // State
  final isLoading = false.obs;
  final categories = <CategoryModel>[].obs;
  final hotels = <HotelModel>[].obs;
  final hotelName = ''.obs;
  final hotelImage = ''.obs;
  final totalPrice = 0.obs;
  
  // Reactive location state (starts empty, dynamically updates on permission status)
  final currentLocationName = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadData();
    fetchCityLocation();
  }
  
  Future<void> fetchCityLocation() async {
    try {
      // 1. Request location permission using PermissionService
      bool isGranted = await PermissionService.requestLocationPermission();
      if (!isGranted) {
        currentLocationName.value = '';
        return;
      }

      // 2. Check if location services are enabled on the device
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        currentLocationName.value = '';
        return;
      }

      // 3. Retrieve location coordinates (high speed fallback to last known location)
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low,
          timeLimit: const Duration(seconds: 4),
        );
      } catch (e) {
        debugPrint("getCurrentPosition failed, trying getLastKnownPosition: $e");
        position = await Geolocator.getLastKnownPosition();
      }

      // If location coordinates are not available, return empty to hide location widgets
      if (position == null) {
        currentLocationName.value = '';
        return;
      }

      // 4. Reverse geocode coordinates to extract exact city name
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          
          // Extract exact city name (place.locality). Fall back to subLocality or subAdministrativeArea if null.
          String? city = (place.locality != null && place.locality!.isNotEmpty)
              ? place.locality
              : (place.subLocality != null && place.subLocality!.isNotEmpty)
                  ? place.subLocality
                  : place.subAdministrativeArea;

          if (city != null && city.isNotEmpty) {
            currentLocationName.value = city;
            return;
          }
        }
      } catch (geocodingError) {
        debugPrint("Geocoding lookup failed: $geocodingError");
      }

      // Fallback fallback city
      currentLocationName.value = "Pudukkottai";
    } catch (e) {
      debugPrint("Error fetching city location: $e");
      currentLocationName.value = '';
    }
  }
  
  Future<void> _loadData() async {
    isLoading.value = true;
    
    final categoriesResult = await repository.getCategories();
    final hotelsResult = await repository.getHotels();
    
    categoriesResult.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (data) {
        categories.value = data;
      },
    );
    
    hotelsResult.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (data) {
        hotels.value = data;
      },
    );
    
    isLoading.value = false;
  }
  
  void refreshData() {
    _loadData();
  }
}
