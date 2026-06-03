/// Repository for profile
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/profile/datasources/profile_local_datasource.dart';
import 'package:foodies/features/profile/datasources/profile_remote_datasource.dart';
import 'package:foodies/features/profile/model/profile_model.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileModel>> getUserProfile();
  Future<Either<Failure, bool>> updateUserProfile();
  Future<Either<Failure, bool>> logout();
}

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource remoteDataSource;
  
  ProfileRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, ProfileModel>> getUserProfile() async {
    try {
      final localUser = await localDataSource.getUserProfile();
      try {
        final user = await remoteDataSource.getUserProfile();
        await localDataSource.saveUserProfile(user);
        return Right(user);
      } catch (e) {
        if (localUser != null) {
          return Right(localUser);
        }
        rethrow;
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> updateUserProfile() async {
    try {
      final success = await remoteDataSource.updateProfile();
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      await localDataSource.clearUser();
      await localDataSource.clearToken();
      return Right(true);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
