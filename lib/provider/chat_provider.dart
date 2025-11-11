import 'package:flutter/material.dart';

class ChatMessage {
  final String name;
  final String message;
  final String time;
  final String imageUrl;

  ChatMessage({
    required this.name,
    required this.message,
    required this.time,
    required this.imageUrl,
  });
}

class ChatProvider extends ChangeNotifier {
  final List<ChatMessage> _chats = [
    ChatMessage(
      name: 'Alice',
      message: 'Hey, how are you?',
      time: '10:30 AM',
      imageUrl: 'https://i.pravatar.cc/150?img=1',
    ),
    ChatMessage(
      name: 'Bob',
      message: 'Let’s catch up soon!',
      time: '9:15 AM',
      imageUrl: 'https://i.pravatar.cc/150?img=2',
    ),
    ChatMessage(
      name: 'Charlie',
      message: 'I sent you the files.',
      time: 'Yesterday',
      imageUrl: 'https://i.pravatar.cc/150?img=3',
    ),
  ];

  List<ChatMessage> get chats => _chats;
}
