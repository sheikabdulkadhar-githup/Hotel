/// Bindings for menu module
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/menu/controller/menu_controller.dart';
import 'package:foodies/features/menu/datasources/menu_local_datasource.dart';
import 'package:foodies/features/menu/datasources/menu_remote_datasource.dart';
import 'package:foodies/features/menu/repository/menu_repository.dart';
import 'package:get/get.dart';

class MenuBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<MenuLocalDataSource>(MenuLocalDataSourceImpl());
    Get.put<MenuRemoteDataSource>(MenuRemoteDataSourceImpl());
    
    // Repository
    Get.put<MenuRepository>(MenuRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<MenuController>(MenuController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
  }
}
