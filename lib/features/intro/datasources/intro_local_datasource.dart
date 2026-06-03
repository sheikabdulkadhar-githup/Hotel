/// Local data source for intro
import 'package:get/get.dart';
import 'package:foodies/core/services/local_storage_service.dart';

abstract class IntroLocalDataSource {
  Future<bool> isIntroCompleted();
  Future<bool> markIntroAsCompleted();
}

class IntroLocalDataSourceImpl extends IntroLocalDataSource {
  LocalStorageService get localStorage => Get.find<LocalStorageService>();

  @override
  Future<bool> isIntroCompleted() async {
    return localStorage.isIntroCompleted();
  }
  
  @override
  Future<bool> markIntroAsCompleted() async {
    return localStorage.setIntroCompleted(true);
  }
}
