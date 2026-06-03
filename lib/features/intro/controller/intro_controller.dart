import 'package:flutter/material.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/intro/repository/intro_repository.dart';
import 'package:get/get.dart';

class IntroController extends GetxController {
  final IntroRepository repository;
  
  IntroController({
    required this.repository,
  });
  
  // Page controller for the PageView slider
  late final PageController pageController;
  
  // Reactive state using GetX observables (.obs)
  final isLoading = false.obs;
  final currentPage = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
    _startWelcomeTimer();
  }
  
  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
  
  // Flash/Splash Screen routing timer logic
  Future<void> _startWelcomeTimer() async {
    // Wait for the splash screen duration to let the route fully initialize
    await Future.delayed(const Duration(milliseconds: 2500));
    
    // Only execute navigation if we are still at the startup/welcome page
    final current = Get.currentRoute;
    if (current == '/' || current == AppRoutes.splash || current.isEmpty) {
      try {
        final result = await repository.isIntroCompleted();
        final isIntroDone = result.getOrElse(() => false);
        
        final localStorageService = Get.find<LocalStorageService>();
        final token = localStorageService.getToken();
        
        if (!isIntroDone) {
          Get.offAllNamed(AppRoutes.intro);
        } else {
          if (token != null && token.isNotEmpty) {
            Get.offAllNamed(AppRoutes.start);
          } else {
            Get.offAllNamed(AppRoutes.login);
          }
        }
      } catch (e) {
        // Fallback to Intro if lookup errors occur
        Get.offAllNamed(AppRoutes.intro);
      }
    }
  }
  
  // Navigation controls for the PageView onboarding
  void setCurrentPage(int index) {
    currentPage.value = index;
  }
  
  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      completeIntro();
    }
  }
  
  void skipIntro() {
    repository.markIntroAsCompleted();
    Get.offAllNamed(AppRoutes.login);
  }
  
  Future<void> completeIntro() async {
    isLoading.value = true;
    
    await repository.markIntroAsCompleted();
    
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.login);
  }
}
