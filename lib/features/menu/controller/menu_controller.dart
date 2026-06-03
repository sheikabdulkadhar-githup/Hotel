/// Controller for menu
import 'package:flutter/material.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/features/menu/model/menu_item_model.dart';
import 'package:foodies/features/menu/repository/menu_repository.dart';
import 'package:get/get.dart';

class MenuController extends GetxController {
  final MenuRepository repository;
  final DataService dataService;
  
  MenuController({
    required this.repository,
    required this.dataService,
  });
  
  // State
  final isLoading = false.obs;
  final hotelName = ''.obs;
  final selectedTab = 2.obs;
  final menuItems = <MenuItemModel>[].obs;
  final showVeg = true.obs;
  final showNonVeg = true.obs;
  final searchQuery = ''.obs;
  
  final searchController = TextEditingController();
  
  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });
    _loadMenu();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
  
  Future<void> _loadMenu() async {
    isLoading.value = true;
    
    final result = await repository.getMenuItems();
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (items) {
        menuItems.value = items;
        hotelName.value = dataService.hname.value.isNotEmpty 
            ? dataService.hname.value 
            : 'Eat Healthy';
      },
    );
    
    isLoading.value = false;
  }
  
  void toggleVeg() {
    showVeg.value = !showVeg.value;
  }
  
  void toggleNonVeg() {
    showNonVeg.value = !showNonVeg.value;
  }
  
  List<MenuItemModel> get filteredMenuItems {
    var filtered = menuItems.toList();
    
    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((item) => 
        item.name.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }
    
    // Apply veg/non-veg filter
    if (showVeg.value && !showNonVeg.value) {
      filtered = filtered.where((item) => item.isVegetarian).toList();
    } else if (!showVeg.value && showNonVeg.value) {
      filtered = filtered.where((item) => !item.isVegetarian).toList();
    } else if (!showVeg.value && !showNonVeg.value) {
      return [];
    }
    
    return filtered;
  }
  
  Future<void> addToCart(MenuItemModel item) async {
    isLoading.value = true;
    
    final result = await repository.addToCart(item);
    
    isLoading.value = false;
    
    result.fold(
      (failure) {
        Get.snackbar('Error', failure.message);
      },
      (success) {
        if (success) {
          Get.snackbar('Success', '${item.name} added to cart');
        }
      },
    );
  }
}
