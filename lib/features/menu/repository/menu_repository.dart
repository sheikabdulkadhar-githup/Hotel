/// Repository for menu
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/menu/datasources/menu_local_datasource.dart';
import 'package:foodies/features/menu/datasources/menu_remote_datasource.dart';
import 'package:foodies/features/menu/model/menu_item_model.dart';
import 'package:dartz/dartz.dart';

abstract class MenuRepository {
  Future<Either<Failure, List<MenuItemModel>>> getMenuItems();
  Future<Either<Failure, bool>> addToCart(MenuItemModel item);
}

class MenuRepositoryImpl extends MenuRepository {
  final MenuLocalDataSource localDataSource;
  final MenuRemoteDataSource remoteDataSource;
  
  MenuRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<MenuItemModel>>> getMenuItems() async {
    try {
      final items = await remoteDataSource.getMenuItems();
      await localDataSource.saveMenuItems(items);
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> addToCart(MenuItemModel item) async {
    try {
      final success = await remoteDataSource.addToCart(item);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
