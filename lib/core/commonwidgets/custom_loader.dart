/// Custom Loader widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';

class CustomLoader extends StatelessWidget {
  final String? message;
  final Color? color;
  final double size;
  
  const CustomLoader({
    super.key,
    this.message,
    this.color,
    this.size = 50,
  });
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                color ?? AppColors.primary,
              ),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ],
      ),
    );
  }
}
