import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/bottomsheet.dart';

class ChatHistoryScreen extends StatelessWidget {
  const ChatHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Bottomsheet>(
      builder: (context, provider, child) {
        if (provider.chatHistory.isEmpty) {
          return const Center(
            child: Text(
              "No Chat History",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          itemCount: provider.chatHistory.length,
          itemBuilder: (context, index) {
            final chat = provider.chatHistory[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: CupertinoColors.activeGreen,
                child: Text(chat.name[0].toUpperCase()),
              ),
              title: Text(chat.name),
              subtitle: Text(chat.lastMessage),
              trailing: Column(
                children: [
                  Text(chat.time),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
