import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/features/cart/model/cart_item_model.dart';

abstract class CartRemoteDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<bool> addToCart(CartItemModel item);
  Future<bool> removeFromCart(String itemId);
  Future<bool> updateQuantity(String itemId, int quantity);
}

class CartRemoteDataSourceImpl extends CartRemoteDataSource {
  
  CartRemoteDataSourceImpl();
  
  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      // For local data, cart is managed by DataService
      // Return empty list as cart items are managed in memory
      return [];
    } catch (e) {
      throw ServerException('Failed to load cart items: ${e.toString()}');
    }
  }
  
  @override
  Future<bool> addToCart(CartItemModel item) async {
    try {
      // For local data, we just return true
      // The cart is managed by DataService
      return true;
    } catch (e) {
      throw ServerException('Failed to add to cart: ${e.toString()}');
    }
  }
  
  @override
  Future<bool> removeFromCart(String itemId) async {
    try {
      // For local data, we just return true
      // The cart is managed by DataService
      return true;
    } catch (e) {
      throw ServerException('Failed to remove from cart: ${e.toString()}');
    }
  }
  
  @override
  Future<bool> updateQuantity(String itemId, int quantity) async {
    try {
      // For local data, we just return true
      // The cart is managed by DataService
      return true;
    } catch (e) {
      throw ServerException('Failed to update quantity: ${e.toString()}');
    }
  }
}
