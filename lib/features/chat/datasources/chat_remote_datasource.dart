/// Remote data source for chat
import 'package:foodies/core/error/exceptions.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/features/chat/model/chat_message_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatMessageModel>> getMessages();
  Future<bool> sendMessage(String message);
}

class ChatRemoteDataSourceImpl extends ChatRemoteDataSource {
  final ApiClient apiClient;
  
  ChatRemoteDataSourceImpl({required this.apiClient});
  
  @override
  Future<List<ChatMessageModel>> getMessages() async {
    try {
      final response = await apiClient.get('/chat/messages');
      return (response as List)
          .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
  
  @override
  Future<bool> sendMessage(String message) async {
    try {
      await apiClient.post('/chat/messages', data: {'message': message});
      return true;
    } on ServerException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      throw ServerException('An unexpected error occurred');
    }
  }
}
