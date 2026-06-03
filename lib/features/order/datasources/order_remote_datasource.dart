/// Remote data source for order
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/features/order/model/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getOrders();
  Future<OrderModel> placeOrder(OrderModel order);
  Future<bool> cancelOrder(String orderId);
}

class OrderRemoteDataSourceImpl extends OrderRemoteDataSource {
  final ApiClient apiClient;
  
  OrderRemoteDataSourceImpl({required this.apiClient});
  
  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final response = await apiClient.get('/orders');
      return (response as List)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<OrderModel> placeOrder(OrderModel order) async {
    try {
      final response = await apiClient.post('/orders', data: order.toJson());
      return OrderModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<bool> cancelOrder(String orderId) async {
    try {
      await apiClient.delete('/orders/$orderId');
      return true;
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
