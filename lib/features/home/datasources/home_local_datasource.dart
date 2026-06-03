/// Local data source for home
import 'package:foodies/features/home/model/category_model.dart';
import 'package:foodies/features/home/model/hotel_model.dart';

abstract class HomeLocalDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<HotelModel>> getHotels();
  Future<bool> saveCategories(List<CategoryModel> categories);
  Future<bool> saveHotels(List<HotelModel> hotels);
}

class HomeLocalDataSourceImpl extends HomeLocalDataSource {
  @override
  Future<List<CategoryModel>> getCategories() async {
    return [
      CategoryModel(id: '1', name: 'Burger', image: 'images/categories/c1.png'),
      CategoryModel(id: '2', name: 'Dosai', image: 'images/categories/c2.png'),
      CategoryModel(id: '3', name: 'Sandwich', image: 'images/categories/c3.png'),
      CategoryModel(id: '4', name: 'Idly', image: 'images/categories/c4.png'),
      CategoryModel(id: '5', name: 'Parotta', image: 'images/categories/c5.png'),
      CategoryModel(id: '6', name: 'Nuggets', image: 'images/categories/c6.png'),
      CategoryModel(id: '7', name: 'Drinks', image: 'images/categories/c7.png'),
      CategoryModel(id: '8', name: 'Briyani', image: 'images/categories/c8.png'),
    ];
  }
  
  @override
  Future<List<HotelModel>> getHotels() async {
    return [
      HotelModel(
        id: '1',
        name: 'Anjappar Chetinadu',
        image: 'images/hotels/h2.png',
        address: 'Pudukkottai',
        deliveryTime: '10-25',
        distance: 0.5,
        rating: 4.0,
        cuisines: ['South Indian', 'Chinese'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '2',
        name: 'Saravana Bhavan',
        image: 'images/hotels/h3.png',
        address: 'Pudukkottai',
        deliveryTime: '10-15',
        distance: 0.3,
        rating: 3.9,
        cuisines: ['South Indian'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '3',
        name: 'Real Arabian',
        image: 'images/hotels/h4.png',
        address: 'Pudukkottai',
        deliveryTime: '10-20',
        distance: 0.4,
        rating: 3.9,
        cuisines: ['Arabian', 'Indian'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '4',
        name: 'Zaitoon',
        image: 'images/hotels/h5.png',
        address: 'Pudukkottai',
        deliveryTime: '8-15',
        distance: 0.2,
        rating: 4.1,
        cuisines: ['Arabian', 'Indian'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '5',
        name: 'KFC',
        image: 'images/hotels/h6.png',
        address: 'Pudukkottai',
        deliveryTime: '15-30',
        distance: 0.4,
        rating: 4.0,
        cuisines: ['Fast Food'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '6',
        name: 'Ammikal',
        image: 'images/hotels/h7.png',
        address: 'Pudukkottai',
        deliveryTime: '13-25',
        distance: 0.6,
        rating: 4.2,
        cuisines: ['South Indian'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '7',
        name: 'Parveen',
        image: 'images/hotels/h8.png',
        address: 'Pudukkottai',
        deliveryTime: '12-20',
        distance: 0.3,
        rating: 3.9,
        cuisines: ['Indian', 'Chinese'],
        deliveryCharge: 25,
      ),
      HotelModel(
        id: '8',
        name: 'Thoppi Vazpa',
        image: 'images/hotels/h9.png',
        address: 'Pudukkottai',
        deliveryTime: '10-30',
        distance: 0.7,
        rating: 4.0,
        cuisines: ['South Indian'],
        deliveryCharge: 25,
      ),
    ];
  }
  
  @override
  Future<bool> saveCategories(List<CategoryModel> categories) async {
    return true;
  }
  
  @override
  Future<bool> saveHotels(List<HotelModel> hotels) async {
    return true;
  }
}
