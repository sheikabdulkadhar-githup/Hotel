library data_service;

/// Data service to load and manage app data from JSON files
import 'package:foodies/core/models/cart_item_model.dart';
import 'package:get/get.dart';

class DataService extends GetxService {

  // Cart management
  final cartItems = <CartItem>[].obs;
  final total = ''.obs;
  final ctotal = ''.obs;
  final hname = ''.obs;
  final pic = ''.obs;
  final amt = 0.obs;
  final hotelName = 'Eat Healthy'.obs;

  void addItem(CartItem item) {
    final index = cartItems.indexWhere((i) => i.name == item.name);
    if (index >= 0) {
      cartItems[index].quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(item);
    }
  }

  void remove(CartItem item) {
    final index = cartItems.indexWhere((i) => i.name == item.name);
    if (index >= 0 && cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      cartItems.refresh();
    } else {
      cartItems.remove(item);
    }
  }

  void removeItem(String name) {
    cartItems.removeWhere((item) => item.name == name);
  }

  void clearCart() {
    cartItems.clear();
  }

  void calculateTotal(int price) {
    total.value = "${price + 37}";
  }

  void updateData(String name, int price, String picPath) {
    hname.value = name;
    amt.value = price;
    pic.value = picPath;
    total.value = "${price + 37}";
  }
}
