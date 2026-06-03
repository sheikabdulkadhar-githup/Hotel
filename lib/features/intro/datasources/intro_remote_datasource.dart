/// Remote data source for intro
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/features/intro/datasources/intro_local_datasource.dart';

abstract class IntroRemoteDataSource {
  Future<bool> isIntroCompleted();
  Future<bool> markIntroAsCompleted();
}

class IntroRemoteDataSourceImpl extends IntroRemoteDataSource {
  final IntroLocalDataSource localDataSource;
  
  IntroRemoteDataSourceImpl({required this.localDataSource});
  
  @override
  Future<bool> isIntroCompleted() async {
    try {
      return await localDataSource.isIntroCompleted();
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<bool> markIntroAsCompleted() async {
    try {
      return await localDataSource.markIntroAsCompleted();
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
