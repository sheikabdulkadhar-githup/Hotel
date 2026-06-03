import 'package:flutter/material.dart';
import 'package:foodies/core/theme/scolors.dart';

class HotelCard extends StatelessWidget {
  final String name;
  final String image;
  final String deliveryTime;
  final double distance;
  final double rating;
  final VoidCallback? onTap;
  
  const HotelCard({
    super.key,
    required this.name,
    required this.image,
    required this.deliveryTime,
    required this.distance,
    required this.rating,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromRGBO(234, 231, 231, 1),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image Container
            Container(
              height: 203,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Scolors.black,
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            // Bottom Info Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row 1: Hotel Name and Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Scolors.black,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "$rating",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Scolors.black,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.star,
                            color: Scolors.yellow,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Row 2: Delivery Details (Time and Distance)
                  Row(
                    children: [
                      const Icon(
                        Icons.timer_sharp,
                        size: 18,
                        color: Color.fromRGBO(73, 71, 71, 1),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "$deliveryTime min",
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: Scolors.black,
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      const Icon(
                        Icons.delivery_dining,
                        size: 18,
                        color: Color.fromRGBO(73, 71, 71, 1),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "$distance miles",
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: Scolors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
