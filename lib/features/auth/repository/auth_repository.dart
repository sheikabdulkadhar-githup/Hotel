/// Repository for authentication
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/auth/datasources/auth_local_datasource.dart';
import 'package:foodies/features/auth/datasources/auth_remote_datasource.dart';
import 'package:foodies/features/auth/model/user_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserModel>> login(String email, String password);
  Future<Either<Failure, UserModel>> register(String email, String password, String name);
  Future<Either<Failure, bool>> logout();
  Future<Either<Failure, UserModel>> getUser();
  Future<Either<Failure, bool>> saveToken(String token);
  Future<Either<Failure, bool>> setAutoLogin(bool enabled);
  Future<Either<Failure, bool>> isAutoLoginEnabled();
  Future<Either<Failure, bool>> forgotPassword(String email);
  Future<Either<Failure, UserModel>> loginWithGoogle({
    required String idToken,
    required String email,
    required String name,
    String? avatar,
  });
}

class AuthRepositoryImpl extends AuthRepository {
  final AuthLocalDataSource localDataSource;
  final AuthRemoteDataSource remoteDataSource;
  
  AuthRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, UserModel>> login(String email, String password) async {
    try {
      final user = await remoteDataSource.login(email, password);
      await localDataSource.saveUser(user);
      await localDataSource.saveToken(user.id);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, UserModel>> register(String email, String password, String name) async {
    try {
      final user = await remoteDataSource.register(email, password, name);
      await localDataSource.saveUser(user);
      await localDataSource.saveToken(user.id);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      await localDataSource.clearUser();
      await localDataSource.clearToken();
      await localDataSource.setAutoLogin(false);
      return Right(true);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, UserModel>> getUser() async {
    try {
      final user = await localDataSource.getUser();
      if (user == null) {
        return Left(ServerFailure('User not found'));
      }
      return Right(user);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> saveToken(String token) async {
    try {
      await localDataSource.saveToken(token);
      return Right(true);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> setAutoLogin(bool enabled) async {
    try {
      await localDataSource.setAutoLogin(enabled);
      return Right(true);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> isAutoLoginEnabled() async {
    try {
      final enabled = await localDataSource.isAutoLoginEnabled();
      return Right(enabled);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> forgotPassword(String email) async {
    try {
      await remoteDataSource.forgotPassword(email);
      return Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, UserModel>> loginWithGoogle({
    required String idToken,
    required String email,
    required String name,
    String? avatar,
  }) async {
    try {
      final user = await remoteDataSource.loginWithGoogle(
        idToken: idToken,
        email: email,
        name: name,
        avatar: avatar,
      );
      await localDataSource.saveUser(user);
      await localDataSource.saveToken(user.id);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } on AuthException catch (e) {
      return Left(AuthFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
