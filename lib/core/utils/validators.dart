/// Validation utilities
class Validators {
  // Email validation
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }
  
  // Password validation
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }
  
  // Name validation
  static bool isValidName(String name) {
    return name.isNotEmpty && name.length >= 2;
  }
  
  // Phone validation
  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[6-9]\d{9}$');
    return phoneRegex.hasMatch(phone);
  }
  
  // Empty validation
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }
}
