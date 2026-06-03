/// Bindings for intro module
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/intro/controller/intro_controller.dart';
import 'package:foodies/features/intro/datasources/intro_local_datasource.dart';
import 'package:foodies/features/intro/datasources/intro_remote_datasource.dart';
import 'package:foodies/features/intro/repository/intro_repository.dart';
import 'package:get/get.dart';

class IntroBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    final localDataSource = IntroLocalDataSourceImpl();
    Get.put<IntroLocalDataSource>(localDataSource);
    Get.put<IntroRemoteDataSource>(IntroRemoteDataSourceImpl(
      localDataSource: localDataSource,
    ));
    
    // Repository
    Get.put<IntroRepository>(IntroRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<IntroController>(IntroController(
      repository: Get.find(),
    ));
  }
}
