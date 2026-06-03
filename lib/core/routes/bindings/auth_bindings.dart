/// Bindings for auth module
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/auth/controller/auth_controller.dart';
import 'package:foodies/features/auth/datasources/auth_local_datasource.dart';
import 'package:foodies/features/auth/datasources/auth_remote_datasource.dart';
import 'package:foodies/features/auth/repository/auth_repository.dart';
import 'package:get/get.dart';

class AuthBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<AuthLocalDataSource>(AuthLocalDataSourceImpl(
      localStorage: Get.find<LocalStorageService>(),
    ));
    Get.put<AuthRemoteDataSource>(AuthRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    
    // Repository
    Get.put<AuthRepository>(AuthRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<AuthController>(AuthController(
      repository: Get.find(),
    ));
  }
}
