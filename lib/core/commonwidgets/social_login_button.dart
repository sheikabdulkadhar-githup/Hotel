/// Social Login Button widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class SocialLoginButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback? onTap;
  
  const SocialLoginButton({
    super.key,
    required this.iconPath,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey[200],
          border: Border.all(
            color: AppColors.textSecondary,
            width: 2,
          ),
        ),
        child: Center(
          child: Image.asset(
            iconPath,
            width: 30,
            height: 30,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
