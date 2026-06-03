/// Bindings for chat module
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/chat/controller/chat_controller.dart';
import 'package:foodies/features/chat/datasources/chat_local_datasource.dart';
import 'package:foodies/features/chat/datasources/chat_remote_datasource.dart';
import 'package:foodies/features/chat/repository/chat_repository.dart';
import 'package:get/get.dart';

class ChatBindings extends Bindings {
  @override
  void dependencies() {
    // Data service (guard against double-registration from main.dart)
    if (!Get.isRegistered<DataService>()) {
      Get.put<DataService>(DataService());
    }
    
    // Datasources
    Get.put<ChatLocalDataSource>(ChatLocalDataSourceImpl());
    Get.put<ChatRemoteDataSource>(ChatRemoteDataSourceImpl(
      apiClient: ApiClient(),
    ));
    
    // Repository
    Get.put<ChatRepository>(ChatRepositoryImpl(
      localDataSource: Get.find(),
      remoteDataSource: Get.find(),
    ));
    
    // Controller
    Get.put<ChatController>(ChatController(
      repository: Get.find(),
    ));
  }
}
