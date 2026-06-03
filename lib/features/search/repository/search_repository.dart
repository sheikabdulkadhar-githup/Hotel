/// Repository for search
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/search/datasources/search_local_datasource.dart';
import 'package:foodies/features/search/datasources/search_remote_datasource.dart';
import 'package:foodies/features/search/model/search_result_model.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<SearchResultModel>>> search(String query);
}

class SearchRepositoryImpl extends SearchRepository {
  final SearchLocalDataSource localDataSource;
  final SearchRemoteDataSource remoteDataSource;
  
  SearchRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<SearchResultModel>>> search(String query) async {
    try {
      final results = await remoteDataSource.search(query);
      await localDataSource.saveSearchHistory(query);
      return Right(results);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
