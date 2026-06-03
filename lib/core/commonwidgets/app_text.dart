/// App Text widget with consistent styling
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_text_styles.dart';

enum TextType {
  heading1,
  heading2,
  heading3,
  bodyLarge,
  bodyMedium,
  bodySmall,
  button,
  caption,
  price,
  priceLarge,
  category,
  rating,
}

class AppText extends StatelessWidget {
  final String data;
  final TextType type;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  final double? height;

  const AppText(
    this.data, {
    super.key,
    this.type = TextType.bodyMedium,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.decoration,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle? style;

    switch (type) {
      case TextType.heading1:
        style = AppTextStyles.heading1;
        break;
      case TextType.heading2:
        style = AppTextStyles.heading2;
        break;
      case TextType.heading3:
        style = AppTextStyles.heading3;
        break;
      case TextType.bodyLarge:
        style = AppTextStyles.bodyLarge;
        break;
      case TextType.bodyMedium:
        style = AppTextStyles.bodyMedium;
        break;
      case TextType.bodySmall:
        style = AppTextStyles.bodySmall;
        break;
      case TextType.button:
        style = AppTextStyles.button;
        break;
      case TextType.caption:
        style = AppTextStyles.caption;
        break;
      case TextType.price:
        style = AppTextStyles.price;
        break;
      case TextType.priceLarge:
        style = AppTextStyles.priceLarge;
        break;
      case TextType.category:
        style = AppTextStyles.category;
        break;
      case TextType.rating:
        style = AppTextStyles.rating;
        break;
    }

    return Text(
      data,
      style: style?.copyWith(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        decoration: decoration,
      ),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
    );
  }
}
