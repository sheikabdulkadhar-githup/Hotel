library auth_screen;

/// Auth Screen
import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/commonwidgets/social_login_button.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/auth/controller/auth_controller.dart';
import 'package:foodies/features/auth/screen/widgets/auth_background.dart';
import 'package:get/get.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    final h = MediaQuery.of(context).size.height;

    return AuthBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        body: Obx(() {
          final mode = controller.authMode.value;
          return SafeArea(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(
                      height: mode == AuthMode.login ? h * 0.1 : h * 0.05,
                    ),
                    Text(
                      mode == AuthMode.login
                          ? "Login to your account."
                          : "Register your account.",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Scolors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Please sign in to your account",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Scolors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: controller.emailController,
                      label: 'Email Address',
                      hintText: mode == AuthMode.login
                          ? 'Email'
                          : 'Enter your Email',
                      validationMessage: controller.emailError.value.isEmpty
                          ? null
                          : controller.emailError.value,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) => controller.validateEmail(),
                    ),
                    const SizedBox(height: 15),
                    if (mode == AuthMode.signup) ...[
                      CustomTextField(
                        controller: controller.nameController,
                        label: 'Enter Name',
                        hintText: 'Enter your name',
                        validationMessage: controller.nameError.value.isEmpty
                            ? null
                            : controller.nameError.value,
                        onChanged: (_) => controller.validateName(),
                      ),
                      const SizedBox(height: 15),
                    ],
                    CustomTextField(
                      controller: controller.passwordController,
                      label: mode == AuthMode.login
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
                          color: Scolors.grey,
                        ),
                      ),
                      validationMessage: controller.passwordError.value.isEmpty
                          ? null
                          : controller.passwordError.value,
                      onChanged: (_) => controller.validatePassword(),
                    ),
                    if (mode == AuthMode.login) ...[
                      const SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: controller.forgotPassword,
                          child: const Text(
                            "Forgot password?",
                            style: TextStyle(
                              color: Scolors.black,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : (mode == AuthMode.login
                                ? controller.login
                                : controller.register),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Scolors.orange,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              width: 25,
                              height: 25,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Scolors.white,
                                ),
                                strokeWidth: 3,
                              ),
                            )
                          : Text(
                              mode == AuthMode.login ? "Sign In" : "Register",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Scolors.white,
                              ),
                            ),
                    ),
                    const SizedBox(height: 15),
                    const Row(
                      children: [
                        Expanded(
                          child: Divider(thickness: 2, color: Scolors.white),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            "Or sign in with",
                            style: TextStyle(
                              color: Scolors.black,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(thickness: 2, color: Scolors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SocialLoginButton(
                          iconPath: 'images/google.png',
                          onTap: controller.loginWithGoogle,
                        ),
                        SocialLoginButton(
                          iconPath: 'images/Facebook.png',
                          onTap: () => _handleSocialLogin('Facebook'),
                        ),
                        SocialLoginButton(
                          iconPath: 'images/apple.png',
                          onTap: () => _handleSocialLogin('Apple'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          mode == AuthMode.login
                              ? "Don't have an account?"
                              : "Already have an account?",
                          style: const TextStyle(
                            color: Scolors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            controller.setAuthMode(
                              mode == AuthMode.login
                                  ? AuthMode.signup
                                  : AuthMode.login,
                            );
                          },
                          child: Text(
                            mode == AuthMode.login ? "Register" : "sign in",
                            style: const TextStyle(
                              color: Scolors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationThickness: 2,
                              decorationColor: Scolors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  void _handleSocialLogin(String provider) {
    Get.snackbar(
      'Coming Soon',
      '$provider login will be available soon',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Scolors.orange,
      colorText: Scolors.white,
    );
  }
}
