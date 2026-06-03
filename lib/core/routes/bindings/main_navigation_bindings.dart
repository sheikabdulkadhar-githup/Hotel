import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/datasources/home_local_datasource.dart';
import 'package:foodies/features/home/datasources/home_remote_datasource.dart';
import 'package:foodies/features/home/repository/home_repository.dart';
import 'package:foodies/features/cart/controller/cart_controller.dart';
import 'package:foodies/features/cart/datasources/cart_local_datasource.dart';
import 'package:foodies/features/cart/datasources/cart_remote_datasource.dart';
import 'package:foodies/features/cart/repository/cart_repository.dart';
import 'package:foodies/features/profile/controller/profile_controller.dart';
import 'package:foodies/features/profile/datasources/profile_local_datasource.dart';
import 'package:foodies/features/profile/datasources/profile_remote_datasource.dart';
import 'package:foodies/features/profile/repository/profile_repository.dart';
import 'package:foodies/features/chat/controller/chat_controller.dart';
import 'package:foodies/features/chat/datasources/chat_local_datasource.dart';
import 'package:foodies/features/chat/datasources/chat_remote_datasource.dart';
import 'package:foodies/features/chat/repository/chat_repository.dart';
import 'package:foodies/features/order/controller/order_controller.dart';
import 'package:foodies/features/order/datasources/order_local_datasource.dart';
import 'package:foodies/features/order/datasources/order_remote_datasource.dart';
import 'package:foodies/features/order/repository/order_repository.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/features/main_navigation/controller/main_navigation_controller.dart';
import 'package:get/get.dart';

class MainNavigationBindings extends Bindings {
  @override
  void dependencies() {
    // Navigation Controller
    Get.lazyPut<MainNavigationController>(() => MainNavigationController());
    
    // Data service (if not already initialized)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Home dependencies
    Get.lazyPut<HomeLocalDataSource>(() => HomeLocalDataSourceImpl());
    Get.lazyPut<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl());
    Get.lazyPut<HomeRepository>(() => HomeRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    Get.lazyPut<HomeController>(() => HomeController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
    
    // Cart dependencies
    Get.lazyPut<CartLocalDataSource>(() => CartLocalDataSourceImpl());
    Get.lazyPut<CartRemoteDataSource>(() => CartRemoteDataSourceImpl());
    Get.lazyPut<CartRepository>(() => CartRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    Get.lazyPut<CartController>(() => CartController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
    
    // Profile dependencies
    Get.lazyPut<ProfileLocalDataSource>(() => ProfileLocalDataSourceImpl(
      localStorage: Get.find<LocalStorageService>(),
    ));
    Get.lazyPut<ProfileRemoteDataSource>(() => ProfileRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    Get.lazyPut<ProfileRepository>(() => ProfileRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    Get.lazyPut<ProfileController>(() => ProfileController(
      repository: Get.find(),
    ));
    
    // Chat dependencies
    Get.lazyPut<ChatLocalDataSource>(() => ChatLocalDataSourceImpl());
    Get.lazyPut<ChatRemoteDataSource>(() => ChatRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    Get.lazyPut<ChatRepository>(() => ChatRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    Get.lazyPut<ChatController>(() => ChatController(
      repository: Get.find(),
    ));

    // Order dependencies (lazyLoaded for Profile page status references)
    Get.lazyPut<OrderLocalDataSource>(() => OrderLocalDataSourceImpl());
    Get.lazyPut<OrderRemoteDataSource>(() => OrderRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    Get.lazyPut<OrderController>(() => OrderController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
  }
}
