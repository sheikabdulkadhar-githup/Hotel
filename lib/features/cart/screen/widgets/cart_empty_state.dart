/// Cart Empty State widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/empty_state_widget.dart';
import 'package:foodies/core/theme/app_colors.dart';

class CartEmptyState extends StatelessWidget {
  const CartEmptyState({super.key});
  
  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: Icons.shopping_cart_outlined,
      title: 'Cart is empty',
      message: 'Looks like you haven\'t added any items to your cart yet',
      actionText: 'Browse Menu',
      onAction: () {},
    );
  }
}
