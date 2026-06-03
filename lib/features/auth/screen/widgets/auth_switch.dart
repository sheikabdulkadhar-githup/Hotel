/// Auth Switch widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/app_text.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';
import 'package:foodies/features/auth/controller/auth_controller.dart';
import 'package:foodies/features/auth/screen/widgets/auth_background.dart';
import 'package:get/get.dart';

class AuthSwitch extends StatelessWidget {
  final AuthController controller;
  
  const AuthSwitch({
    super.key,
    required this.controller,
  });
  
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            controller.authMode.value == AuthMode.login 
              ? "Don't have an account?" 
              : 'Already have an account?',
            type: TextType.bodyMedium,
            color: AppColors.textWhite,
          ),
          TextButton(
            onPressed: () {
              controller.setAuthMode(
                controller.authMode.value == AuthMode.login 
                  ? AuthMode.signup 
                  : AuthMode.login,
              );
            },
            child: AppText(
              controller.authMode.value == AuthMode.login ? 'Register' : 'Sign in',
              type: TextType.bodyMedium,
              color: AppColors.textWhite,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      );
    });
  }
}
