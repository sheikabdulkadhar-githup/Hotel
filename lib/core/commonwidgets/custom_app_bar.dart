/// Custom App Bar widget
import 'package:flutter/material.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool centerTitle;
  final VoidCallback? onLeadingPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool elevation;
  
  const CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.centerTitle = true,
    this.onLeadingPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ?? (title != null ? Text(
        title!,
        style: Theme.of(context).appBarTheme.titleTextStyle,
      ) : null),
      leading: leading ?? (onLeadingPressed != null ? IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, size: 24),
        onPressed: onLeadingPressed,
      ) : null),
      actions: actions,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? AppColors.primary,
      foregroundColor: foregroundColor ?? AppColors.textWhite,
      elevation: elevation ? 4 : 0,
    );
  }
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
