/// Cart Item widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/app_text.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/utils/constants.dart';
import 'package:foodies/features/cart/controller/cart_controller.dart';
import 'package:foodies/features/cart/model/cart_item_model.dart';

class CartItem extends StatelessWidget {
  final CartItemModel item;
  final CartController controller;
  
  const CartItem({
    super.key,
    required this.item,
    required this.controller,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppConstants.cartItemHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFDAD8D8),
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
      ),
      child: Row(
        children: [
          Checkbox(
            value: false,
            onChanged: (bool? value) {},
            activeColor: AppColors.primary,
            checkColor: AppColors.textWhite,
          ),
          Image.asset(
            item.image,
            height: AppConstants.cartItemImageSize,
            width: AppConstants.cartItemImageSize,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: AppConstants.cartItemImageSize,
                width: AppConstants.cartItemImageSize,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: AppConstants.iconSizeXL),
              );
            },
          ),
          const SizedBox(width: AppConstants.paddingMD),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  item.name,
                  type: TextType.bodyMedium,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: AppConstants.paddingSM),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      onPressed: () => controller.updateQuantity(item.id, item.quantity - 1),
                      icon: const Icon(Icons.remove_circle_outline, size: AppConstants.iconSizeLG),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: AppConstants.paddingSM),
                    AppText(
                      '${item.quantity}',
                      type: TextType.bodyLarge,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(width: AppConstants.paddingSM),
                    IconButton(
                      onPressed: () => controller.updateQuantity(item.id, item.quantity + 1),
                      icon: const Icon(Icons.add_circle_outline, size: AppConstants.iconSizeLG),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: AppConstants.paddingMD),
                    AppText(
                      '₹${item.price}',
                      type: TextType.bodyLarge,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.paddingSM),
          IconButton(
            onPressed: () => controller.removeFromCart(item.id),
            icon: const Icon(Icons.delete, size: AppConstants.iconSizeLG, color: Colors.red),
          ),
          const SizedBox(width: AppConstants.paddingSM),
        ],
      ),
    );
  }
}
