/// Controller for chat
import 'package:flutter/material.dart';
import 'package:foodies/features/chat/model/chat_message_model.dart';
import 'package:foodies/features/chat/repository/chat_repository.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final ChatRepository repository;

  ChatController({required this.repository});

  // State
  final isLoading = false.obs;
  final messages = <ChatMessageModel>[].obs;
  final messageController = TextEditingController();

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    // Start with empty messages so user can start chat fresh
    messages.value = [];
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Append User message reactively
    messages.add(
      ChatMessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: 'user',
        senderName: 'Sheik',
        message: text,
        createdAt: DateTime.now(),
      ),
    );

    messageController.clear();

    // Automated reply logic matching your bot specifications
    Future.delayed(const Duration(seconds: 1), () {
      final reply = generateBotReply(text);
      messages.add(
        ChatMessageModel(
          id: 'bot_${DateTime.now().millisecondsSinceEpoch}',
          senderId: 'bot',
          senderName: 'Support Bot',
          message: reply,
          createdAt: DateTime.now(),
        ),
      );
    });
  }

  final List<Map<String, String>> supportPrompts = [
    {"label": "👋 Hello", "value": "Hi"},
    {"label": "🚚 Where is my order?", "value": "Where is my order"},
    {
      "label": "🕒 Arrival time?",
      "value": "Tell me the time to arrive my order",
    },
    {"label": "⚡ Deliver faster", "value": "I want fast"},
    {"label": "✔️ Okay", "value": "Okay"},
  ];

  String generateBotReply(String userMessage) {
    final cleanMessage = userMessage.trim().toLowerCase();

    // Map trigger keywords/phrases to their bot reply generators
    final matchers = <bool Function(String), String Function()>{
      (msg) => msg.contains('hello') || msg.contains('hi'): () =>
          'Hi there! How can I help you today?',

      (msg) => msg.contains('where is my order'): () =>
          'Your order is coming on the way.',

      (msg) => msg.contains('tell me the time to arrive my order'): () {
        final arrivalTime = DateTime.now().add(const Duration(minutes: 10));
        final hour = arrivalTime.hour.toString().padLeft(2, '0');
        final minute = arrivalTime.minute.toString().padLeft(2, '0');
        return 'Your order will arrive at $hour:$minute.';
      },

      (msg) => msg.contains('okay'): () => 'Thank you...',

      (msg) => msg.contains('i want fast'): () =>
          'Sorry for the delay. Please wait a few minutes.',
    };

    // Find the first matcher that matches the clean message
    for (final matcher in matchers.entries) {
      if (matcher.key(cleanMessage)) {
        return matcher.value();
      }
    }

    return "Sorry, I can't understand. Could you please specify?";
  }
}
