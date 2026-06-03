/// Repository for order
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/error/failures.dart';
import 'package:foodies/features/order/datasources/order_local_datasource.dart';
import 'package:foodies/features/order/datasources/order_remote_datasource.dart';
import 'package:foodies/features/order/model/order_model.dart';
import 'package:dartz/dartz.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderModel>>> getOrders();
  Future<Either<Failure, OrderModel>> placeOrder(OrderModel order);
  Future<Either<Failure, bool>> cancelOrder(String orderId);
}

class OrderRepositoryImpl extends OrderRepository {
  final OrderLocalDataSource localDataSource;
  final OrderRemoteDataSource remoteDataSource;
  
  OrderRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });
  
  @override
  Future<Either<Failure, List<OrderModel>>> getOrders() async {
    try {
      final orders = await remoteDataSource.getOrders();
      return Right(orders);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, OrderModel>> placeOrder(OrderModel order) async {
    try {
      final orderModel = await remoteDataSource.placeOrder(order);
      await localDataSource.placeOrder(orderModel);
      return Right(orderModel);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> cancelOrder(String orderId) async {
    try {
      final success = await remoteDataSource.cancelOrder(orderId);
      return Right(success);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.toString()));
    } catch (e) {
      return Left(ServerFailure('An unexpected error occurred'));
    }
  }
}
