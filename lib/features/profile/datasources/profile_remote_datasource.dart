/// Remote data source for profile
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/features/profile/model/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getUserProfile();
  Future<bool> updateProfile();
  Future<void> logout();
}

class ProfileRemoteDataSourceImpl extends ProfileRemoteDataSource {
  final ApiClient apiClient;
  
  ProfileRemoteDataSourceImpl({required this.apiClient});
  
  @override
  Future<ProfileModel> getUserProfile() async {
    try {
      final response = await apiClient.get('/profile');
      return ProfileModel.fromJson(response);
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<bool> updateProfile() async {
    try {
      await apiClient.put('/profile', data: {});
      return true;
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<void> logout() async {
    try {
      await apiClient.post('/logout');
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
