import 'package:flutter/material.dart';

class ChatMessage {
  final String message;
  final bool isUser;

  ChatMessage({required this.message, required this.isUser});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(message: text, isUser: true));
    });

    _controller.clear();

    _autoReply(text);
  }

  void _autoReply(String userMessage) {
    Future.delayed(Duration(seconds: 1), () {
      String reply = _generateBotReply(userMessage);

      setState(() {
        _messages.add(ChatMessage(message: reply, isUser: false));
      });
    });
  }

  String _generateBotReply(String userMessage) {
    if (userMessage.toLowerCase().contains('hello')) {
      return 'Hi there! How can I help you today?';
    } else if (userMessage.toLowerCase().contains('hi')) {
      return 'Hi there! How can I help you today?';
    } else if (userMessage.toLowerCase().contains('where is my order')) {
      return 'You Order is Coming on the Way.';
    } else if (userMessage.toLowerCase().contains(
      'tell me the time to arrive my order',
    )) {
      return 'Your order is arrive in ${DateTime.now().hour}:${DateTime.now().minute + 10}';
    } else if (userMessage.toLowerCase().contains('where is my order')) {
      return 'Sorry for the late Please wait a few minutes';
    } else if (userMessage.toLowerCase().contains('okay')) {
      return 'Thank you...';
    } else if (userMessage.toLowerCase().contains('i want fast')) {
      return 'Sorry for the late Please wait a few minutes';
    } else {
      return 'sorry i can\'t understand . what you stold you';
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color.fromRGBO(204, 193, 192, 100),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(
              height: h > 900
                  ? 80
                  : h > 799
                  ? 60
                  : h > 700
                  ? 40
                  : 10,
            ),
            Center(
              child: Text(
                "Chat Us...",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 150,
              width: 400,
              child: Text(
                "Its for demo. enter the given message to get the replies that messages are ('hi','where is my order','when my order come','where is my order','tell me the time to arrive my order','i want fast')",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                reverse: true,
                padding: EdgeInsets.all(10),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[_messages.length - 1 - index];
                  return Align(
                    alignment: message.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 4),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: message.isUser
                            ? Colors.blueAccent
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        message.message,
                        style: TextStyle(
                          color: message.isUser ? Colors.white : Colors.black87,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: _sendMessage,
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15),

                  SizedBox(
                    height: 50,
                    width: 85,
                    child: ElevatedButton(
                      onPressed: () => _sendMessage(_controller.text),
                      child: Icon(
                        Icons.send,
                        size: 35,
                        color: Color.fromRGBO(255, 120, 0, 1),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
