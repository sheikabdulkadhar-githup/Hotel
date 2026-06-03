/// Repository for cart
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/cart/datasources/cart_local_datasource.dart';
import 'package:foodies/features/cart/datasources/cart_remote_datasource.dart';
import 'package:foodies/features/cart/model/cart_item_model.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItemModel>>> getCartItems();
  Future<Either<Failure, bool>> addToCart(CartItemModel item);
  Future<Either<Failure, bool>> removeFromCart(String itemId);
  Future<Either<Failure, bool>> updateQuantity(String itemId, int quantity);
  Future<Either<Failure, bool>> clearCart();
}

class CartRepositoryImpl extends CartRepository {
  final CartLocalDataSource localDataSource;
  final CartRemoteDataSource remoteDataSource;
  
  CartRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<CartItemModel>>> getCartItems() async {
    try {
      final items = await remoteDataSource.getCartItems();
      return Right(items);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> addToCart(CartItemModel item) async {
    try {
      final success = await remoteDataSource.addToCart(item);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> removeFromCart(String itemId) async {
    try {
      final success = await remoteDataSource.removeFromCart(itemId);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> updateQuantity(String itemId, int quantity) async {
    try {
      final success = await remoteDataSource.updateQuantity(itemId, quantity);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> clearCart() async {
    try {
      final success = await localDataSource.clearCart();
      return Right(success);
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
