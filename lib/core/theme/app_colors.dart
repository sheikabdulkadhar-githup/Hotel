library app_colors;

/// Application color palette
import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFFF7800);
  static const Color primaryLight = Color(0xFFFF9D4D);
  static const Color primaryDark = Color(0xFFCC6200);
  static const Color activeDot = Color(0xFFD53301);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF333333);
  static const Color secondaryLight = Color(0xFF666666);
  static const Color secondaryDark = Color(0xFF1A1A1A);
  
  // Background Colors
  static const Color background = Color(0xFFCCC1C0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
  static const Color textWhite = Color(0xFFFFFFFF);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);
  
  // Social Colors
  static const Color google = Color(0xFF4285F4);
  static const Color facebook = Color(0xFF1877F2);
  static const Color apple = Color(0xFF000000);
  
  // Rating Colors
  static const Color star = Color(0xFFFFC107);
  static const Color starEmpty = Color(0xFFE0E0E0);
  
  // Order Status Colors
  static const Color orderPending = Color(0xFFFFC107);
  static const Color orderConfirmed = Color(0xFF2196F3);
  static const Color orderDelivering = Color(0xFFFF9800);
  static const Color orderDelivered = Color(0xFF4CAF50);
  static const Color orderCancelled = Color(0xFFE53935);
}
