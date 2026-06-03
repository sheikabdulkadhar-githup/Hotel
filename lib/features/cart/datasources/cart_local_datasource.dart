/// Local data source for cart
import 'package:foodies/features/cart/model/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<bool> addToCart(CartItemModel item);
  Future<bool> removeFromCart(String itemId);
  Future<bool> updateQuantity(String itemId, int quantity);
  Future<bool> clearCart();
}

class CartLocalDataSourceImpl extends CartLocalDataSource {
  @override
  Future<List<CartItemModel>> getCartItems() async {
    return [];
  }
  
  @override
  Future<bool> addToCart(CartItemModel item) async {
    return true;
  }
  
  @override
  Future<bool> removeFromCart(String itemId) async {
    return true;
  }
  
  @override
  Future<bool> updateQuantity(String itemId, int quantity) async {
    return true;
  }
  
  @override
  Future<bool> clearCart() async {
    return true;
  }
}
