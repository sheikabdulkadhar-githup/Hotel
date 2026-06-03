/// Extension methods for common operations
import 'package:flutter/material.dart';
import 'package:get/get.dart';

extension BuildContextExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  
  double get width => Get.width;
  double get height => Get.height;
  
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;
}

extension StringExtension on String {
  bool get isEmail => RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  bool get isPhone => RegExp(r'^[6-9]\d{9}$').hasMatch(this);
  
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

extension NumberExtension on num {
  String toCurrency() => '₹${toStringAsFixed(2)}';
  String toPercentage() => '${toStringAsFixed(1)}%';
}

extension DateTimeExtension on DateTime {
  String formatDate() {
    return '${day.toString().padLeft(2, '0')}-${month.toString().padLeft(2, '0')}-${year}';
  }
  
  String formatTime() {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }
}
