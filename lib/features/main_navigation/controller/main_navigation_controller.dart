import 'package:get/get.dart';

class MainNavigationController extends GetxController {
  // Observable current index for bottom navigation bar
  final currentIndex = 0.obs;
  
  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
