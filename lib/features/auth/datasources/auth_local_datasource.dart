/// Local data source for authentication
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/auth/model/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getUser();
  Future<bool> saveUser(UserModel user);
  Future<bool> clearUser();
  Future<bool> saveToken(String token);
  Future<String?> getToken();
  Future<bool> clearToken();
  Future<bool> setAutoLogin(bool enabled);
  Future<bool> isAutoLoginEnabled();
}

class AuthLocalDataSourceImpl extends AuthLocalDataSource {
  final LocalStorageService localStorage;
  
  AuthLocalDataSourceImpl({required this.localStorage});
  
  @override
  Future<UserModel?> getUser() async {
    final userId = localStorage.getUserId();
    if (userId == null) return null;
    
    return UserModel(
      id: userId,
      email: localStorage.getUserEmail() ?? '',
      name: localStorage.getUserName() ?? '',
      phone: localStorage.getUserPhone(),
    );
  }
  
  @override
  Future<bool> saveUser(UserModel user) async {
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
  Future<bool> saveToken(String token) async => await localStorage.setToken(token);
  
  @override
  Future<String?> getToken() async => await localStorage.getToken();
  
  @override
  Future<bool> clearToken() async => await localStorage.clearToken();
  
  @override
  Future<bool> setAutoLogin(bool enabled) async => await localStorage.setAutoLogin(enabled);
  
  @override
  Future<bool> isAutoLoginEnabled() async => await localStorage.isAutoLoginEnabled();
}
