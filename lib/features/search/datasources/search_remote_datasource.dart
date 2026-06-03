/// Remote data source for search
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/features/search/model/search_result_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<SearchResultModel>> search(String query);
}

class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final ApiClient apiClient;
  
  SearchRemoteDataSourceImpl({required this.apiClient});
  
  @override
  Future<List<SearchResultModel>> search(String query) async {
    try {
      final response = await apiClient.get('/search?q=$query');
      return (response as List)
          .map((e) => SearchResultModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
