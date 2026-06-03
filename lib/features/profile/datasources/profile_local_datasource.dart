/// Local data source for profile
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/profile/model/profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<ProfileModel?> getUserProfile();
  Future<bool> saveUserProfile(ProfileModel user);
  Future<bool> updateProfile(ProfileModel user);
  Future<bool> clearUser();
  Future<bool> clearToken();
}

class ProfileLocalDataSourceImpl extends ProfileLocalDataSource {
  final LocalStorageService localStorage;
  
  ProfileLocalDataSourceImpl({required this.localStorage});
  
  @override
  Future<ProfileModel?> getUserProfile() async {
    final userId = localStorage.getUserId();
    if (userId == null) return null;
    
    return ProfileModel(
      id: userId,
      email: localStorage.getUserEmail() ?? '',
      name: localStorage.getUserName() ?? '',
      phone: localStorage.getUserPhone(),
    );
  }
  
  @override
  Future<bool> saveUserProfile(ProfileModel user) async {
    await localStorage.setUserId(user.id);
    await localStorage.setUserEmail(user.email);
    await localStorage.setUserName(user.name);
    if (user.phone != null) await localStorage.setUserPhone(user.phone!);
    return true;
  }
  
  @override
  Future<bool> updateProfile(ProfileModel user) async {
    await localStorage.setUserId(user.id);
    await localStorage.setUserEmail(user.email);
    await localStorage.setUserName(user.name);
    if (user.phone != null) await localStorage.setUserPhone(user.phone!);
    return true;
  }
  
  @override
  Future<bool> clearUser() async {
    await localStorage.clearUserId();
    await localStorage.clearUserEmail();
    await localStorage.clearUserName();
    await localStorage.clearUserPhone();
    return true;
  }
  
  @override
  Future<bool> clearToken() async {
    await localStorage.clearToken();
    return true;
  }
}
