import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/features/menu/model/menu_item_model.dart';

abstract class MenuRemoteDataSource {
  Future<List<MenuItemModel>> getMenuItems();
  Future<bool> addToCart(MenuItemModel item);
}

class MenuRemoteDataSourceImpl extends MenuRemoteDataSource {
  
  MenuRemoteDataSourceImpl();
  
  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    try {
      final jsonString = await rootBundle.loadString('data/menu_items.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((item) {
        return MenuItemModel(
          id: item['id'].toString(),
          name: item['name'] as String,
          description: item['description'] as String,
          price: item['price'] as int,
          rating: (item['rating'] as num).toDouble(),
          image: item['image'] as String,
          variants: ['Regular', 'Large'],
          isVegetarian: false,
          isVegan: false,
          isPopular: item['rating'] >= 4.0,
          calories: 350,
          prepTime: '15-20 min',
        );
      }).toList();
    } catch (e) {
      throw ServerException('Failed to load menu items: ${e.toString()}');
    }
  }
  
  @override
  Future<bool> addToCart(MenuItemModel item) async {
    try {
      // For local data, we just return true
      // The cart is managed by DataService
      return true;
    } catch (e) {
      throw ServerException('Failed to add to cart: ${e.toString()}');
    }
  }
}
