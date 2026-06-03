/// Bindings for search module
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/search/controller/search_controller.dart';
import 'package:foodies/features/search/datasources/search_local_datasource.dart';
import 'package:foodies/features/search/datasources/search_remote_datasource.dart';
import 'package:foodies/features/search/repository/search_repository.dart';
import 'package:get/get.dart';

class SearchBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<SearchLocalDataSource>(SearchLocalDataSourceImpl());
    Get.put<SearchRemoteDataSource>(SearchRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    
    // Repository
    Get.put<SearchRepository>(SearchRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<SearchController>(SearchController(
      repository: Get.find(),
    ));
  }
}
