class MessageModel {
  final String text;
  final bool isMe;
  final String senderName;

  MessageModel({
    required this.text,
    required this.isMe,
    required this.senderName,
  });
}