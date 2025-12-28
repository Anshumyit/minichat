import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/bottomsheet.dart';
import 'messagescreen.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Bottomsheet>(
      builder: (context, provider, child) {
        if (provider.users.isEmpty) {
          return const Center(
            child: Text(
              "No Users Added",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          itemCount: provider.users.length,
          itemBuilder: (context, index) {
            final user = provider.users[index];
            return ListTile(
              leading: Stack(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.deepPurpleAccent,
                    child: Text(
                      user.name[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              subtitle: Text(
                user.isOnline ? "Online" : user.lastSeen,
                style: const TextStyle(color: Colors.green),
              ),
              title: Text(user.name),
              onTap: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => OnePerson(user.name),

                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

