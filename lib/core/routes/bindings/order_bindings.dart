/// Bindings for order module
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/order/controller/order_controller.dart';
import 'package:foodies/features/order/datasources/order_local_datasource.dart';
import 'package:foodies/features/order/datasources/order_remote_datasource.dart';
import 'package:foodies/features/order/repository/order_repository.dart';
import 'package:get/get.dart';

class OrderBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<OrderLocalDataSource>(OrderLocalDataSourceImpl());
    Get.put<OrderRemoteDataSource>(OrderRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    
    // Repository
    Get.put<OrderRepository>(OrderRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<OrderController>(OrderController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
  }
}
