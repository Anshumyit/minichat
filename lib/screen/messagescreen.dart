import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/chatprovider.dart';

class OnePerson extends StatefulWidget {
  final String name;
  OnePerson(this.name, {super.key});

  @override
  State<OnePerson> createState() => _OnePersonState();
}

class _OnePersonState extends State<OnePerson> {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
              spreadRadius: 2,
              offset: const Offset(0, 4), // shadow position
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back, size: 20),
                  ),
                  const SizedBox(width: 25),

                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.deepPurpleAccent,
                    child: Text(
                      widget.name[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        "Online",
                        style: TextStyle(fontSize: 10, color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: provider.messages.length,
                itemBuilder: (_, i) {
                  final msg = provider.messages[i];
                 /* return _chatBubble(msg);*/
                 return Row(
                    mainAxisAlignment: msg.isMe
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (!msg.isMe)
                        CircleAvatar(
                          radius: 16,
                          child: Text(msg.senderName[0].toUpperCase()),
                        ),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        padding: const EdgeInsets.all(12),
                        constraints: const BoxConstraints(maxWidth: 260),
                        decoration: BoxDecoration(
                          color: msg.isMe ? Colors.blue : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          msg.text,
                          style: TextStyle(color: msg.isMe ? Colors.white : Colors.black),
                        ),
                      ),

                      if (msg.isMe)
                        const CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.blue,
                          child: Text("M", style: TextStyle(color: Colors.white)),
                        ),
                    ],
                  );
                },
              ),
            ),
            // _inputBar(provider),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: "Type a message",
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (controller.text.trim().isEmpty) return;
                      provider.sendMessage(controller.text.trim());
                      controller.clear();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
