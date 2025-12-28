import 'package:flutter/material.dart';
import 'package:minichat/screen/buttonScreen.dart';
import 'package:provider/provider.dart';

import 'controller/bottomsheet.dart';
import 'controller/chatprovider.dart';

void main() {
  runApp(
    MultiProvider(providers: 
    [
      ChangeNotifierProvider(create: (_)=>Bottomsheet()),
      ChangeNotifierProvider(create: (_)=>ChatProvider())
    ],
     child:  MyApp()
    ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bottombutton(),
    );
  }
}
