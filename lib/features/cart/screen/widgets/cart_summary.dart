/// Cart Summary widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/app_text.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';
import 'package:foodies/features/cart/controller/cart_controller.dart';
import 'package:get/get.dart';

class CartSummary extends StatelessWidget {
  final CartController controller;
  
  const CartSummary({
    super.key,
    required this.controller,
  });
  
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          CustomButton(
            text: 'Order Now',
            onPressed: () => _handleOrder(),
            fullWidth: true,
            height: 50,
          ),
          const SizedBox(height: AppDimensions.xxl),
        ],
      );
    });
  }
  
  void _handleOrder() {
    if (controller.cartItems.isEmpty) {
      Get.snackbar('Error', 'Cart is empty');
      return;
    }
    
    Get.toNamed('/selected');
  }
}
