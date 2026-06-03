/// Auth Form widget
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/theme/app_colors.dart';
import 'package:foodies/core/theme/app_dimensions.dart';
import 'package:foodies/features/auth/controller/auth_controller.dart';
import 'package:foodies/features/auth/screen/widgets/auth_background.dart';
import 'package:get/get.dart';

class AuthForm extends StatelessWidget {
  final AuthController controller;
  
  const AuthForm({
    super.key,
    required this.controller,
  });
  
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          CustomTextField(
            controller: controller.emailController,
            label: 'Email Address',
            hintText: controller.authMode.value == AuthMode.login 
              ? 'Enter your email' 
              : 'Enter your Email',
            validationMessage: controller.emailError.value,
            keyboardType: TextInputType.emailAddress,
            onChanged: (_) => controller.validateEmail(),
          ),
          const SizedBox(height: AppDimensions.sm),
          if (controller.authMode.value == AuthMode.signup) ...[
            CustomTextField(
              controller: controller.nameController,
              label: 'Enter Name',
              hintText: 'Enter your name',
              validationMessage: controller.nameError.value,
              onChanged: (_) => controller.validateName(),
            ),
            const SizedBox(height: AppDimensions.sm),
          ],
          CustomTextField(
            controller: controller.passwordController,
            label: controller.authMode.value == AuthMode.login 
              ? 'Password' 
              : 'Enter your Password',
            hintText: 'Password',
            obscureText: controller.isPasswordVisible.value,
            suffixIcon: IconButton(
              onPressed: controller.togglePasswordVisibility,
              icon: Icon(
                controller.isPasswordVisible.value 
                  ? Icons.visibility_off 
                  : Icons.visibility,
                color: AppColors.textSecondary,
              ),
            ),
            validationMessage: controller.passwordError.value,
            onChanged: (_) => controller.validatePassword(),
          ),
          const SizedBox(height: AppDimensions.sm),
          if (controller.authMode.value == AuthMode.login) ...[
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: controller.forgotPassword,
                child: Text(
                  'Forgot password?',
                  style: TextStyle(color: AppColors.textWhite),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.md),
          ],
          CustomButton(
            text: controller.authMode.value == AuthMode.login ? 'Sign In' : 'Register',
            onPressed: controller.authMode.value == AuthMode.login 
              ? controller.login 
              : controller.register,
            isLoading: controller.isLoading.value,
            fullWidth: true,
            height: 50,
          ),
        ],
      );
    });
  }
}
