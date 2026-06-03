/// Local data source for chat
import 'package:foodies/features/chat/model/chat_message_model.dart';

abstract class ChatLocalDataSource {
  Future<List<ChatMessageModel>> getMessages();
  Future<bool> sendMessage(ChatMessageModel message);
}

class ChatLocalDataSourceImpl extends ChatLocalDataSource {
  @override
  Future<List<ChatMessageModel>> getMessages() async {
    return [
      ChatMessageModel(
        id: '1',
        senderId: 'bot',
        senderName: 'Bot',
        message: 'Hi there! How can I help you today?',
        createdAt: DateTime.now(),
      ),
    ];
  }
  
  @override
  Future<bool> sendMessage(ChatMessageModel message) async {
    return true;
  }
}
