/// Menu Item Card widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class MenuItemCard extends StatelessWidget {
  final String name;
  final int price;
  final double rating;
  final String image;
  final String description;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  
  const MenuItemCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
    this.onTap,
    this.onAddToCart,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFFB7B2B8),
            width: 3,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    '₹$price',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Row(
                    children: [
                      Text(
                        '$rating',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(width: 5),
                      Icon(
                        Icons.star,
                        color: AppColors.star,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 19,
                        width: 70,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDF7F78),
                          borderRadius: BorderRadius.circular(AppDimensions.fullRadius),
                        ),
                        child: Text(
                          'Must try',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFFD32518),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 35,
                    width: 250,
                    child: Text(
                      'Hygienic and Organic preferred to make foods... read more',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 13,
              right: 8,
              child: Container(
                height: 110,
                width: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.lgRadius),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 14,
              right: 16,
              child: Container(
                height: 40,
                width: 90,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.lgRadius),
                  color: const Color(0xFFE19B9B),
                ),
                child: TextButton(
                  onPressed: onAddToCart,
                  child: Text(
                    'ADD +',
                    style: const TextStyle(
                      color: Color(0xFFFD1101),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
