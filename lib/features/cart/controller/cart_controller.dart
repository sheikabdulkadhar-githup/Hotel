library cart_controller;

/// Controller for cart
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/cart/model/cart_item_model.dart';
import 'package:foodies/features/cart/repository/cart_repository.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final CartRepository repository;
  final DataService dataService;
  
  CartController({
    required this.repository,
    required this.dataService,
  });
  
  // State
  final isLoading = false.obs;
  final cartItems = <CartItemModel>[].obs;
  var totalPrice = 0.obs;
  var deliveryCharge = 25;
  var tax = 12;
  final promoCode = ''.obs;
  final discount = 0.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadCartItems();
  }
  
  Future<void> _loadCartItems() async {
    isLoading.value = true;
    
    final result = await repository.getCartItems();
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (items) {
        cartItems.value = items;
        _calculateTotal();
      },
    );
    
    isLoading.value = false;
  }
  
  void _calculateTotal() {
    final subtotal = cartItems.fold(0, (sum, item) => sum + item.totalPrice);
    totalPrice.value = subtotal + deliveryCharge + tax - discount.value;
  }
  
  void applyPromoCode() {
    if (promoCode.value.isEmpty) {
      Get.snackbar('Error', 'Please enter a promo code');
      return;
    }
    
    // Simple promo code logic - in real app, validate with backend
    if (promoCode.value.toUpperCase() == 'SAVE10') {
      discount.value = 10;
      _calculateTotal();
      Get.snackbar('Success', 'Promo code applied! ₹10 discount');
    } else if (promoCode.value.toUpperCase() == 'SAVE20') {
      discount.value = 20;
      _calculateTotal();
      Get.snackbar('Success', 'Promo code applied! ₹20 discount');
    } else {
      Get.snackbar('Error', 'Invalid promo code');
    }
  }
  
  Future<void> addToCart(CartItemModel item) async {
    isLoading.value = true;
    
    final result = await repository.addToCart(item);
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          _loadCartItems();
          Get.snackbar('Success', 'Item added to cart');
        }
      },
    );
  }
  
  Future<void> removeFromCart(String itemId) async {
    isLoading.value = true;
    
    final result = await repository.removeFromCart(itemId);
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          _loadCartItems();
        }
      },
    );
  }
  
  Future<void> updateQuantity(String itemId, int quantity) async {
    if (quantity < 1) {
      removeFromCart(itemId);
      return;
    }
    
    isLoading.value = true;
    
    final result = await repository.updateQuantity(itemId, quantity);
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          _loadCartItems();
        }
      },
    );
  }
  
  Future<void> clearCart() async {
    isLoading.value = true;
    
    final result = await repository.clearCart();
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          cartItems.clear();
          totalPrice.value = 0;
        }
      },
    );
  }
}
