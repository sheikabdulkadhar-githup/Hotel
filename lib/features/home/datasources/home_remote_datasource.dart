import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/features/home/model/category_model.dart';
import 'package:foodies/features/home/model/hotel_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<HotelModel>> getHotels();
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  
  HomeRemoteDataSourceImpl();
  
  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final jsonString = await rootBundle.loadString('data/categories.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((item) {
        return CategoryModel(
          id: item['id'].toString(),
          name: item['name'] as String,
          image: item['icon'] as String,
        );
      }).toList();
    } catch (e) {
      throw ServerException('Failed to load categories: ${e.toString()}');
    }
  }
  
  @override
  Future<List<HotelModel>> getHotels() async {
    try {
      final jsonString = await rootBundle.loadString('data/hotels.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((item) {
        return HotelModel(
          id: item['id'].toString(),
          name: item['name'] as String,
          image: item['image'] as String,
          address: '${item['distance']} away',
          deliveryTime: item['deliveryTime'] as String,
          distance: double.parse(item['distance'].toString().replaceAll(' miles', '')),
          rating: (item['rating'] as num).toDouble(),
          reviewCount: (item['ratingCount'] as num).toDouble(),
          cuisines: ['Fast Food', 'Indian'],
          isPopular: item['rating'] >= 4.0,
          isOpen: true,
          deliveryCharge: 37.0,
        );
      }).toList();
    } catch (e) {
      throw ServerException('Failed to load hotels: ${e.toString()}');
    }
  }
}
