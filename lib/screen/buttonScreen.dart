import 'package:flutter/material.dart';
import 'package:minichat/screen/offers.dart';
import 'package:minichat/screen/settings.dart';
import 'package:provider/provider.dart';
import '../controller/bottomsheet.dart';
import 'home.dart';

class Bottombutton extends StatelessWidget {
  Bottombutton({super.key});

  final List<Widget> screens = [HomeScreen(), Offerscreen(), settingScreen()];

  @override
  Widget build(BuildContext context) {
    return Consumer<Bottomsheet>(
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: value.CurrentIndex,
            children: screens,
          ),
          bottomNavigationBar: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: value.CurrentIndex,
              onTap: value.selectedChange,
              unselectedItemColor: Colors.grey,
              selectedItemColor: Colors.lightBlueAccent,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.messenger_outline_outlined),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.local_offer_sharp),
                  label: "Offers",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: "Settings",
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
