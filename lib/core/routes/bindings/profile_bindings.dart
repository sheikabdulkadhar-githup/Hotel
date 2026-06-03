/// Bindings for profile module
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:foodies/features/profile/controller/profile_controller.dart';
import 'package:foodies/features/profile/datasources/profile_local_datasource.dart';
import 'package:foodies/features/profile/datasources/profile_remote_datasource.dart';
import 'package:foodies/features/profile/repository/profile_repository.dart';
import 'package:get/get.dart';

class ProfileBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<ProfileLocalDataSource>(ProfileLocalDataSourceImpl(
      localStorage: Get.find<LocalStorageService>(),
    ));
    Get.put<ProfileRemoteDataSource>(ProfileRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    
    // Repository
    Get.put<ProfileRepository>(ProfileRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<ProfileController>(ProfileController(
      repository: Get.find(),
    ));
  }
}
