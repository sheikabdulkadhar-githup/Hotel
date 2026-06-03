/// Repository for home
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/home/datasources/home_local_datasource.dart';
import 'package:foodies/features/home/datasources/home_remote_datasource.dart';
import 'package:foodies/features/home/model/category_model.dart';
import 'package:foodies/features/home/model/hotel_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<CategoryModel>>> getCategories();
  Future<Either<Failure, List<HotelModel>>> getHotels();
}

class HomeRepositoryImpl extends HomeRepository {
  final HomeLocalDataSource localDataSource;
  final HomeRemoteDataSource remoteDataSource;
  
  HomeRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      await localDataSource.saveCategories(categories);
      return Right(categories);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, List<HotelModel>>> getHotels() async {
    try {
      final hotels = await remoteDataSource.getHotels();
      await localDataSource.saveHotels(hotels);
      return Right(hotels);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
