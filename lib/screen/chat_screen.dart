import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/widgets/common_app_bar.dart';
import '../provider/chat_provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chatProvider = Provider.of<ChatProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),
      appBar: CommonAppBar(
        showBackButton: false,
        title: "Chat",
      ),      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: chatProvider.chats.length,
        itemBuilder: (context, index) {
          final chat = chatProvider.chats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat.imageUrl),
              radius: 25,
            ),
            title: Text(
              chat.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(chat.message),
            trailing: Text(
              chat.time,
              style: const TextStyle(color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
