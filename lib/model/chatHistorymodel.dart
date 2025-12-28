class ChatHistoryModel {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;

  ChatHistoryModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
  });
}
