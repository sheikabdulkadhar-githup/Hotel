library local_storage_service;

/// Local storage service using SharedPreferences
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService extends GetxService {
  static LocalStorageService get instance => Get.find();
  
  late final SharedPreferences _prefs;
  
  Future<LocalStorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // Intro
  bool isIntroCompleted() => _prefs.getBool('intro_completed') ?? false;
  Future<bool> setIntroCompleted(bool completed) => _prefs.setBool('intro_completed', completed);
  
  // Token
  String? getToken() => _prefs.getString('token');
  Future<bool> setToken(String token) => _prefs.setString('token', token);
  Future<bool> clearToken() => _prefs.remove('token');
  
  // User Info
  String? getUserId() => _prefs.getString('user_id');
  Future<bool> setUserId(String userId) => _prefs.setString('user_id', userId);
  Future<bool> clearUserId() => _prefs.remove('user_id');
  
  String? getUserEmail() => _prefs.getString('user_email');
  Future<bool> setUserEmail(String email) => _prefs.setString('user_email', email);
  Future<bool> clearUserEmail() => _prefs.remove('user_email');
  
  String? getUserName() => _prefs.getString('user_name');
  Future<bool> setUserName(String name) => _prefs.setString('user_name', name);
  Future<bool> clearUserName() => _prefs.remove('user_name');
  
  String? getUserPhone() => _prefs.getString('user_phone');
  Future<bool> setUserPhone(String phone) => _prefs.setString('user_phone', phone);
  Future<bool> clearUserPhone() => _prefs.remove('user_phone');
  
  // Auto Login
  bool isAutoLoginEnabled() => _prefs.getBool('auto_login') ?? false;
  Future<bool> setAutoLogin(bool enabled) => _prefs.setBool('auto_login', enabled);
  
  // Clear All
  Future<bool> clearAll() => _prefs.clear();
}
