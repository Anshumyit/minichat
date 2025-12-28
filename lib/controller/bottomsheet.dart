import 'package:flutter/widgets.dart';
import '../model/chatHistorymodel.dart';
import '../model/usermodel.dart';


class Bottomsheet with ChangeNotifier{
 int CurrentIndex=0;

  void selectedChange(int value){
   CurrentIndex=value;
   notifyListeners();
 }

 int selectedButton=0;

  void ButtonChange(int index){
   selectedButton=index;
   notifyListeners();
  }

  List<ChatUser> users =[];

  void addPerson(String name){
   if(name.isNotEmpty){
    // users.add(name);
    users.add(
     ChatUser(
      name: name.trim(),
      isOnline: true,
      lastSeen: "Online",
     ),
    );

    chatHistory.add(
     ChatHistoryModel(
      name: name.trim(),
      lastMessage: "No messages yet",
      time: "Now",
      unreadCount: 0,
     ),
    );
   }
   notifyListeners();
  }


 void UserState(int index) {
  final user = users[index];

  users[index] = ChatUser(
   name: user.name,
   isOnline: !user.isOnline,
   lastSeen: user.isOnline ? "5 min ago" : "Online",
  );

  notifyListeners();
 }

 List<ChatHistoryModel> chatHistory = [];


 }


