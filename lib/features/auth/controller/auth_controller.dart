library auth_controller;

/// Controller for authentication
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/utils/validators.dart';
import 'package:foodies/features/auth/repository/auth_repository.dart';
import 'package:foodies/core/services/google_auth_service.dart';
import 'package:get/get.dart';

enum AuthMode { login, signup }

class AuthController extends GetxController {
  final AuthRepository repository;
  final GoogleAuthService _googleAuthService = GoogleAuthService();
  
  AuthController({
    required this.repository,
  });
  
  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  
  // Form state
  final isLoading = false.obs;
  final isPasswordVisible = true.obs;
  final authMode = AuthMode.login.obs;
  
  // Validation state
  final emailError = ''.obs;
  final passwordError = ''.obs;
  final nameError = ''.obs;
  
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }
  
  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
  
  // Set auth mode
  void setAuthMode(AuthMode mode) {
    authMode.value = mode;
    clearErrors();
  }
  
  // Validate email
  void validateEmail() {
    if (emailController.text.isEmpty) {
      emailError.value = 'Email is required';
    } else if (!Validators.isValidEmail(emailController.text)) {
      emailError.value = 'Please enter a valid email';
    } else {
      emailError.value = '';
    }
  }
  
  // Validate password
  void validatePassword() {
    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
    } else if (passwordController.text.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
    } else {
      passwordError.value = '';
    }
  }
  
  // Validate name
  void validateName() {
    if (authMode.value == AuthMode.signup) {
      if (nameController.text.isEmpty) {
        nameError.value = 'Name is required';
      } else if (nameController.text.length < 2) {
        nameError.value = 'Name must be at least 2 characters';
      } else {
        nameError.value = '';
      }
    }
  }
  
  // Clear all errors
  void clearErrors() {
    emailError.value = '';
    passwordError.value = '';
    nameError.value = '';
  }
  
  // Login
  Future<void> login() async {
    validateEmail();
    validatePassword();
    
    if (emailError.value.isNotEmpty || passwordError.value.isNotEmpty) {
      return;
    }
    
    isLoading.value = true;
    
    final result = await repository.login(
      emailController.text.trim(),
      passwordController.text,
    );
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar(
          'Login Failed',
          failure.message,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      (user) {
        Get.offAllNamed(AppRoutes.start);
      },
    );
  }
  
  // Register
  Future<void> register() async {
    validateEmail();
    validatePassword();
    validateName();
    
    if (emailError.value.isNotEmpty || 
        passwordError.value.isNotEmpty || 
        nameError.value.isNotEmpty) {
      return;
    }
    
    isLoading.value = true;
    
    final result = await repository.register(
      emailController.text.trim(),
      passwordController.text,
      nameController.text.trim(),
    );
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar(
          'Registration Failed',
          failure.message,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      (user) {
        Get.snackbar(
          'Success',
          'Registration successful!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        setAuthMode(AuthMode.login);
      },
    );
  }
  
  // Forgot password
  Future<void> forgotPassword() async {
    validateEmail();
    
    if (emailError.value.isNotEmpty) {
      return;
    }
    
    isLoading.value = true;
    
    try {
      await repository.forgotPassword(emailController.text.trim());
      isLoading.value = false;
      
      Get.snackbar(
        'Success',
        'Password reset link sent to your email',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Failed to send reset link',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
  
  // Logout
  Future<void> logout() async {
    isLoading.value = true;
    
    // Sign out from Google as well in case the user logged in with Google
    try {
      await _googleAuthService.signOut();
    } catch (_) {}
    
    final result = await repository.logout();
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar(
          'Logout Failed',
          failure.message,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
      (_) {
        Get.offAllNamed(AppRoutes.splash);
      },
    );
  }

  // Google Sign-In
  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    clearErrors();
    
    try {
      debugPrint('Starting Google Sign-In...');
      
      final googleUser = await _googleAuthService.signIn();
      
      if (googleUser == null) {
        isLoading.value = false;
        debugPrint('Google Sign-In cancelled by user');
        Get.snackbar(
          'Cancelled',
          'Google sign-in was cancelled.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
        return;
      }
      
      debugPrint('Google Sign-In successful: ${googleUser.email}');
      debugPrint('Getting authentication details...');
      
      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;
      
      debugPrint('ID Token: ${idToken != null ? "Available" : "NULL"}');
      debugPrint('Access Token: ${accessToken != null ? "Available" : "NULL"}');
      
      final tokenToUse = idToken ?? accessToken ?? 'google_auth_token_${googleUser.id}';
      
      debugPrint('Authenticating with backend...');
      
      final result = await repository.loginWithGoogle(
        idToken: tokenToUse,
        email: googleUser.email,
        name: googleUser.displayName ?? 'Google User',
        avatar: googleUser.photoUrl,
      );
      
      isLoading.value = false;
      
      result.fold(
        (failure) {
          debugPrint('Google Sign-In backend error: ${failure.message}');
          Get.snackbar(
            'Google Sign-In Failed',
            failure.message,
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red,
            colorText: Colors.white,
            duration: const Duration(seconds: 3),
          );
        },
        (user) {
          debugPrint('Google Sign-In complete: ${user.name}');
          Get.snackbar(
            'Success',
            'Successfully logged in as ${user.name}!',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green,
            colorText: Colors.white,
            duration: const Duration(seconds: 2),
          );
          Get.offAllNamed(AppRoutes.start);
        },
      );
    } on Exception catch (e) {
      isLoading.value = false;
      debugPrint('Google Sign-In Exception: $e');
      Get.snackbar(
        'Google Sign-In Error',
        'An error occurred: ${e.toString()}',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      isLoading.value = false;
      debugPrint('Google Sign-In Unexpected Error: $e');
      Get.snackbar(
        'Google Sign-In Error',
        'An unexpected error occurred during Google Sign-In.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }
}
