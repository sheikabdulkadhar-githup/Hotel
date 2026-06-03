/// Bindings for cart module
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/cart/controller/cart_controller.dart';
import 'package:foodies/features/cart/datasources/cart_local_datasource.dart';
import 'package:foodies/features/cart/datasources/cart_remote_datasource.dart';
import 'package:foodies/features/cart/repository/cart_repository.dart';
import 'package:get/get.dart';

class CartBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<CartLocalDataSource>(CartLocalDataSourceImpl());
    Get.put<CartRemoteDataSource>(CartRemoteDataSourceImpl());
    
    // Repository
    Get.put<CartRepository>(CartRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<CartController>(CartController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
  }
}
