/// Controller for profile
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/profile/repository/profile_repository.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final ProfileRepository repository;
  
  ProfileController({
    required this.repository,
  });
  
  // State
  final isLoading = false.obs;
  final userName = ''.obs;
  final userEmail = ''.obs;
  final userPhone = ''.obs;
  final userAvatar = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadUserProfile();
  }
  
  Future<void> _loadUserProfile() async {
    isLoading.value = true;
    
    final result = await repository.getUserProfile();
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (user) {
        userName.value = user.name;
        userEmail.value = user.email;
        if (user.phone != null) userPhone.value = user.phone!;
      },
    );
    
    isLoading.value = false;
  }
  
  Future<void> updateProfile() async {
    isLoading.value = true;
    
    final result = await repository.updateUserProfile();
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          Get.snackbar('Success', 'Profile updated successfully');
        }
      },
    );
  }
  
  Future<void> logout() async {
    isLoading.value = true;
    
    final result = await repository.logout();
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          Get.offAllNamed('/');
        }
      },
    );
  }
}
