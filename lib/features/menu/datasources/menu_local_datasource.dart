/// Local data source for menu
import 'package:foodies/features/menu/model/menu_item_model.dart';

abstract class MenuLocalDataSource {
  Future<List<MenuItemModel>> getMenuItems();
  Future<bool> saveMenuItems(List<MenuItemModel> items);
  Future<bool> addToCart(MenuItemModel item);
}

class MenuLocalDataSourceImpl extends MenuLocalDataSource {
  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    return [
      MenuItemModel(
        id: '1',
        name: 'Noodles',
        description: 'Chinese style noodles',
        price: 250,
        rating: 4.2,
        image: 'images/orderlist/pic4.png',
        variants: ['Spicy', 'Normal'],
        isVegetarian: true,
        calories: 450,
        prepTime: '15 min',
      ),
      MenuItemModel(
        id: '2',
        name: 'Burger',
        description: 'Crispy chicken burger',
        price: 160,
        rating: 3.8,
        image: 'images/orderlist/pic1.png',
        variants: ['Spicy', 'Normal'],
        isVegetarian: false,
        calories: 350,
        prepTime: '10 min',
      ),
      MenuItemModel(
        id: '3',
        name: 'Pasta',
        description: 'Italian pasta',
        price: 230,
        rating: 3.5,
        image: 'images/orderlist/pic6.png',
        variants: ['Spicy', 'Normal'],
        isVegetarian: true,
        calories: 400,
        prepTime: '15 min',
      ),
      MenuItemModel(
        id: '4',
        name: 'Sandwich',
        description: 'Grilled sandwich',
        price: 180,
        rating: 3.9,
        image: 'images/orderlist/pic2.png',
        variants: ['Veg', 'Non-Veg'],
        isVegetarian: true,
        calories: 300,
        prepTime: '10 min',
      ),
      MenuItemModel(
        id: '5',
        name: 'Pizza',
        description: 'Cheesy pizza',
        price: 350,
        rating: 4.3,
        image: 'images/orderlist/pic5.png',
        variants: ['Spicy', 'Normal'],
        isVegetarian: true,
        calories: 500,
        prepTime: '20 min',
      ),
      MenuItemModel(
        id: '6',
        name: 'Shawarma',
        description: 'Arabian shawarma',
        price: 190,
        rating: 3.8,
        image: 'images/orderlist/pic3.png',
        variants: ['Spicy', 'Normal'],
        isVegetarian: false,
        calories: 380,
        prepTime: '12 min',
      ),
    ];
  }
  
  @override
  Future<bool> saveMenuItems(List<MenuItemModel> items) async {
    return true;
  }
  
  @override
  Future<bool> addToCart(MenuItemModel item) async {
    return true;
  }
}
