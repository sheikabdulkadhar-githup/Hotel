import 'package:flutter/material.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/order/model/order_model.dart';
import 'package:foodies/features/order/repository/order_repository.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  final OrderRepository repository;
  final DataService dataService;
  
  OrderController({
    required this.repository,
    required this.dataService,
  });
  
  // State & Controllers
  final cookingInstructionsController = TextEditingController();
  final deliveryInstructionsController = TextEditingController();

  final isLoading = false.obs;
  final orderPlaced = false.obs;
  final emergencySelected = false.obs;
  final tipAmount = 0.obs;
  final deliveryStatus = 'confirmed'.obs;

  @override
  void onClose() {
    cookingInstructionsController.dispose();
    deliveryInstructionsController.dispose();
    super.onClose();
  }

  void startSimulatedDeliveryProgress() {
    deliveryStatus.value = 'preparing';
    
    Future.delayed(const Duration(seconds: 5), () {
      if (orderPlaced.value) {
        deliveryStatus.value = 'out_for_delivery';
      }
    });

    Future.delayed(const Duration(seconds: 10), () {
      if (orderPlaced.value) {
        deliveryStatus.value = 'delivered';
      }
    });
  }
  
  Future<void> placeOrder() async {
    isLoading.value = true;
    
    // Create a dummy order for demo purposes
    final order = OrderModel(
      id: 'order_${DateTime.now().millisecondsSinceEpoch}',
      userId: 'user_123',
      items: [],
      subtotal: 250,
      deliveryCharge: 25,
      tax: 12,
      total: 287,
      status: 'pending',
      createdAt: DateTime.now(),
    );
    
    final result = await repository.placeOrder(order);
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success.id.isNotEmpty) {
          orderPlaced.value = true;
          Get.snackbar('Success', 'Order placed successfully');
        }
      },
    );
  }
  
  void resetOrder() {
    orderPlaced.value = false;
    emergencySelected.value = false;
    tipAmount.value = 0;
    deliveryStatus.value = 'confirmed';
  }
}
