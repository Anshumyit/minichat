import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/messageModel.dart';

class ChatProvider with ChangeNotifier {
  final String apiUrl = "https://dummyjson.com/comments?limit=10";

  final List<String> apiReplies = [];

  // Chat messages shown in UI
  final List<MessageModel> messages = [];

  int replyIndex = 0;

  ChatProvider() {
    loadApiMessages();
  }

  /// 🔹 Load API messages ONCE
  Future<void> loadApiMessages() async {
    final response = await http.get(Uri.parse(apiUrl));
    final data = jsonDecode(response.body);

    for (var c in data['comments']) {
      apiReplies.add(c['body']);
    }

    /// First receiver message
    addReceiverMessage();
  }


  void sendMessage(String text) {
    messages.add(
      MessageModel(
        text: text,
        isMe: true,
        senderName: "Me",
      ),
    );
    notifyListeners();

    // Auto reply after sender message
    Future.delayed(const Duration(milliseconds: 500), () {
      addReceiverMessage();
    });
  }

  //  Receiver message (API controlled)
  void addReceiverMessage() {
    if (replyIndex >= apiReplies.length) return;

    messages.add(
      MessageModel(
        text: apiReplies[replyIndex],
        isMe: false,
        senderName: "E",
      ),
    );
    replyIndex++;
    notifyListeners();
  }
}








