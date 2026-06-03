/// Centralized error handling utility
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/core/error/exceptions.dart';

class ErrorHandler {
  static Failure mapExceptionToFailure(Exception e) {
    switch (e.runtimeType) {
      case ServerException:
        return ServerFailure(e.toString());
      case CacheException:
        return CacheFailure(e.toString());
      case NetworkException:
        return NetworkFailure(e.toString());
      case AuthException:
        return AuthFailure(e.toString());
      case ValidationException:
        return ValidationFailure(e.toString());
      default:
        return ServerFailure('An unexpected error occurred');
    }
  }

  static String getErrorMessage(Failure failure) {
    return failure.message;
  }
}
