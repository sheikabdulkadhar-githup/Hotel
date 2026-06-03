/// App Icon Button widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final double? size;
  final double? padding;
  final Color? backgroundColor;
  final bool enabled;
  
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.color,
    this.size,
    this.padding,
    this.backgroundColor,
    this.enabled = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        icon,
        size: size ?? AppDimensions.iconSizeMd,
        color: color ?? AppColors.textPrimary,
      ),
      onPressed: enabled ? onPressed : null,
      padding: EdgeInsets.all(padding ?? AppDimensions.sm),
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.fullRadius),
        ),
      ),
    );
  }
}
