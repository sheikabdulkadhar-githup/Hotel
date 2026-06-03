/// Bindings for home module
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/datasources/home_local_datasource.dart';
import 'package:foodies/features/home/datasources/home_remote_datasource.dart';
import 'package:foodies/features/home/repository/home_repository.dart';
import 'package:get/get.dart';

class HomeBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<HomeLocalDataSource>(HomeLocalDataSourceImpl());
    Get.put<HomeRemoteDataSource>(HomeRemoteDataSourceImpl());
    
    // Repository
    Get.put<HomeRepository>(HomeRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<HomeController>(HomeController(
      repository: Get.find(),
      dataService: Get.find(),
    ));
  }
}
