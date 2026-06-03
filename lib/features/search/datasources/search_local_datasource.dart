/// Local data source for search
import 'package:foodies/features/search/model/search_result_model.dart';

abstract class SearchLocalDataSource {
  Future<List<SearchResultModel>> search(String query);
  Future<bool> saveSearchHistory(String query);
  Future<List<String>> getSearchHistory();
}

class SearchLocalDataSourceImpl extends SearchLocalDataSource {
  @override
  Future<List<SearchResultModel>> search(String query) async {
    // Return mock data for demo
    return [
      SearchResultModel(
        id: '1',
        name: 'Anjappar Chetinadu',
        image: 'images/hotels/h2.png',
        address: 'Pudukkottai',
        rating: 4.0,
        deliveryTime: '10-25',
        distance: 0.5,
      ),
      SearchResultModel(
        id: '2',
        name: 'Saravana Bhavan',
        image: 'images/hotels/h3.png',
        address: 'Pudukkottai',
        rating: 3.9,
        deliveryTime: '10-15',
        distance: 0.3,
      ),
      SearchResultModel(
        id: '3',
        name: 'Real Arabian',
        image: 'images/hotels/h4.png',
        address: 'Pudukkottai',
        rating: 3.9,
        deliveryTime: '10-20',
        distance: 0.4,
      ),
    ];
  }
  
  @override
  Future<bool> saveSearchHistory(String query) async {
    return true;
  }
  
  @override
  Future<List<String>> getSearchHistory() async {
    return [];
  }
}
