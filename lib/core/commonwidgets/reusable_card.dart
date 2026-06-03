/// Reusable Card widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class ReusableCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double? elevation;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  
  const ReusableCard({
    super.key,
    required this.child,
    this.color,
    this.elevation,
    this.margin,
    this.padding,
    this.borderRadius,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin ?? const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: color ?? AppColors.cardBackground,
          borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.mdRadius),
          boxShadow: [
            if (elevation != null && elevation! > 0)
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: elevation! * 2,
                offset: Offset(0, elevation!),
              ),
          ],
        ),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppDimensions.md),
          child: child,
        ),
      ),
    );
  }
}
