/// Order Status Card widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class OrderStatusCard extends StatelessWidget {
  final String orderId;
  final String status;
  final Color statusColor;
  final String itemName;
  final String itemImage;
  final VoidCallback? onTap;
  
  const OrderStatusCard({
    super.key,
    required this.orderId,
    required this.status,
    required this.statusColor,
    required this.itemName,
    required this.itemImage,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 25,
        color: AppColors.surface,
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.lgRadius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order ID: $orderId',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Container(
                    height: 25,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppDimensions.fullRadius),
                      color: statusColor,
                    ),
                    child: Center(
                      child: Text(
                        status,
                        style: const TextStyle(color: AppColors.textWhite),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.md),
              Row(
                children: [
                  Image.asset(
                    itemImage,
                    height: 80,
                    width: 80,
                  ),
                  const SizedBox(width: AppDimensions.lg),
                  Expanded(
                    child: Text(
                      itemName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
