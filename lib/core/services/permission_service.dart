import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> requestLocationPermission() async {
    try {
      PermissionStatus status = await Permission.location.status;
      if (status.isDenied) {
        status = await Permission.location.request();
      }
      return status.isGranted;
    } catch (e) {
      debugPrint("Error requesting location permission: $e");
      return false;
    }
  }

  static Future<String?> getCurrentVillageName() async {
    try {
      // 1. Check and request location permission using permission_handler
      bool isGranted = await requestLocationPermission();
      if (!isGranted) return null;

      // 2. Check if location services are enabled on the device
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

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

      // If location coordinates are not available, return null to hide the location text
      if (position == null) return null;

      // 4. Reverse geocode coordinates to obtain village or town name
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          String? name = (place.subLocality != null && place.subLocality!.isNotEmpty)
              ? place.subLocality
              : place.locality;
          if (name != null && name.isNotEmpty) {
            return name;
          }
        }
      } catch (geocodingError) {
        debugPrint("Geocoding lookup failed: $geocodingError");
      }

      // Fallback name if location coordinates are available but geocoding failed/offline
      return "Pudukkottai";
    } catch (e) {
      debugPrint("Error in getCurrentVillageName: $e");
      return null;
    }
  }
}
