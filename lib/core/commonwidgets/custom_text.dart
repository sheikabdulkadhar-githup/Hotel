import 'dart:ui' show FontFeature, FontVariation;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:foodies/core/theme/app_text_styles.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final String? fontFamily;
  final double? letterSpacing;
  final double? wordSpacing;
  final TextBaseline? textBaseline;
  final double? height;
  final Locale? locale;
  final Paint? foreground;
  final Paint? background;
  final List<Shadow>? shadows;
  final List<FontFeature>? fontFeatures;
  final List<FontVariation>? fontVariations;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final bool? softWrap;
  final TextOverflow? overflow;
  final int? maxLines;
  final double? textScaleFactor;
  final TextScaler? textScaler;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final String? semanticsLabel;
  final VoidCallback? onTap;

  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.fontFamily,
    this.letterSpacing,
    this.wordSpacing,
    this.textBaseline,
    this.height,
    this.locale,
    this.foreground,
    this.background,
    this.shadows,
    this.fontFeatures,
    this.fontVariations,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.textAlign,
    this.textDirection,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.textScaleFactor,
    this.textScaler,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.semanticsLabel,
    this.onTap,
  });

  factory CustomText.heading1(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    List<Shadow>? shadows,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.heading1,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      shadows: shadows,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.heading2(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    List<Shadow>? shadows,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.heading2,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      shadows: shadows,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.heading3(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    List<Shadow>? shadows,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.heading3,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      shadows: shadows,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.bodyLarge(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.bodyLarge,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.bodyMedium(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.bodyMedium,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.bodySmall(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.bodySmall,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  factory CustomText.caption(
    String text, {
    Key? key,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    String? fontFamily,
    double? letterSpacing,
    double? height,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    VoidCallback? onTap,
  }) {
    return CustomText(
      text,
      key: key,
      style: AppTextStyles.caption,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      fontFamily: fontFamily,
      letterSpacing: letterSpacing,
      height: height,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    TextStyle mergedStyle = style ?? const TextStyle();

    if (fontFamily != null && fontFamily!.isNotEmpty) {
      try {
        mergedStyle = GoogleFonts.getFont(fontFamily!, textStyle: mergedStyle);
      } catch (e) {
        mergedStyle = mergedStyle.copyWith(fontFamily: fontFamily);
      }
    }

    mergedStyle = mergedStyle.copyWith(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      textBaseline: textBaseline,
      height: height,
      locale: locale,
      foreground: foreground,
      background: background,
      shadows: shadows,
      fontFeatures: fontFeatures,
      fontVariations: fontVariations,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
      decorationThickness: decorationThickness,
    );

    Widget textWidget = Text(
      text,
      style: mergedStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      softWrap: softWrap,
      overflow: overflow,
      maxLines: maxLines,
      textScaleFactor: textScaleFactor,
      textScaler: textScaler,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      semanticsLabel: semanticsLabel,
    );

    if (onTap != null) {
      textWidget = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: textWidget,
      );
    }

    return textWidget;
  }
}
