/// Local data source for order
import 'package:foodies/features/order/model/order_model.dart';

abstract class OrderLocalDataSource {
  Future<List<OrderModel>> getOrders();
  Future<bool> placeOrder(OrderModel order);
  Future<bool> cancelOrder(String orderId);
}

class OrderLocalDataSourceImpl extends OrderLocalDataSource {
  @override
  Future<List<OrderModel>> getOrders() async {
    return [];
  }
  
  @override
  Future<bool> placeOrder(OrderModel order) async {
    return true;
  }
  
  @override
  Future<bool> cancelOrder(String orderId) async {
    return true;
  }
}
