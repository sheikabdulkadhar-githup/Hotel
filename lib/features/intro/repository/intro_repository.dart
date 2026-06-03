/// Repository for intro
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/intro/datasources/intro_local_datasource.dart';
import 'package:foodies/features/intro/datasources/intro_remote_datasource.dart';
import 'package:dartz/dartz.dart';

abstract class IntroRepository {
  Future<Either<Failure, bool>> isIntroCompleted();
  Future<Either<Failure, bool>> markIntroAsCompleted();
}

class IntroRepositoryImpl extends IntroRepository {
  final IntroLocalDataSource localDataSource;
  final IntroRemoteDataSource remoteDataSource;
  
  IntroRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, bool>> isIntroCompleted() async {
    try {
      final completed = await remoteDataSource.isIntroCompleted();
      return Right(completed);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> markIntroAsCompleted() async {
    try {
      await remoteDataSource.markIntroAsCompleted();
      await localDataSource.markIntroAsCompleted();
      return Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
