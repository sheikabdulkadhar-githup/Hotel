import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:foodies/Approuter.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/services/local_storage_service.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  try {
    await Get.putAsync(() => LocalStorageService().init());
  } catch (e) {
    debugPrint('Error initializing LocalStorageService: $e');
  }
  
  // Initialize data service
  final dataService = DataService();
  Get.put(dataService);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Foodies',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: Approuter(),
    );
  }
}
