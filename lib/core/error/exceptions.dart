/// Custom exceptions for the application
class ServerException implements Exception {
  final String message;
  
  ServerException([this.message = 'An unexpected error occurred']);
  
  @override
  String toString() => 'ServerException: $message';
}

class CacheException implements Exception {
  final String message;
  
  CacheException([this.message = 'A cache error occurred']);
  
  @override
  String toString() => 'CacheException: $message';
}

class NetworkException implements Exception {
  final String message;
  
  NetworkException([this.message = 'Network error occurred']);
  
  @override
  String toString() => 'NetworkException: $message';
}

class AuthException implements Exception {
  final String message;
  
  AuthException([this.message = 'Authentication failed']);
  
  @override
  String toString() => 'AuthException: $message';
}

class ValidationException implements Exception {
  final String message;
  
  ValidationException([this.message = 'Validation failed']);
  
  @override
  String toString() => 'ValidationException: $message';
}
