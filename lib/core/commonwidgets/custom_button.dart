/// Custom Button widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

enum ButtonType { primary, secondary, outline, text }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;
  final bool fullWidth;
  final double? height;
  final double? width;
  final IconData? icon;
  final Color? textColor;
  final Color? borderColor;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.isLoading = false,
    this.fullWidth = false,
    this.height,
    this.width,
    this.icon,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    switch (type) {
      case ButtonType.primary:
        return _buildPrimaryButton(theme);
      case ButtonType.secondary:
        return _buildSecondaryButton(theme);
      case ButtonType.outline:
        return _buildOutlineButton(theme);
      case ButtonType.text:
        return _buildTextButton(theme);
    }
  }

  Widget _buildPrimaryButton(ThemeData theme) {
    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height ?? AppDimensions.buttonMd,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.mdRadius),
          ),
          elevation: 2,
        ),
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildSecondaryButton(ThemeData theme) {
    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height ?? AppDimensions.buttonMd,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.mdRadius),
          ),
          elevation: 2,
        ),
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildOutlineButton(ThemeData theme) {
    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height ?? AppDimensions.buttonMd,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: textColor ?? AppColors.primary,
          side: BorderSide(color: borderColor ?? AppColors.primary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.mdRadius),
          ),
        ),
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildTextButton(ThemeData theme) {
    return SizedBox(
      width: width,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          foregroundColor: textColor ?? AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    if (isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.textWhite),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                text,
                style: theme.textTheme.labelLarge,
              ),
            ),
          ),
        ],
      );
    }

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        style: theme.textTheme.labelLarge,
      ),
    );
  }
}
