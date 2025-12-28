import 'package:flutter/material.dart';
import 'package:minichat/controller/chatprovider.dart';
import 'package:minichat/screen/userscreen.dart';
import 'package:provider/provider.dart';

import '../controller/bottomsheet.dart';
import '../custom/widget/tab.dart';
import 'chat_history.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            floating: true,
            snap: true,
            pinned: false,
            elevation: 0,
            expandedHeight: 100,
            collapsedHeight: 100,

            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Center(
                  child: Consumer<Bottomsheet>(
                    builder: (context, provider, _) {
                      return Container(
                        width: 210,
                        height: 45,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TabButton(context, "User", 0, provider),
                            TabButton(
                              context,
                              "Chat History",
                              1,
                              provider,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          SliverFillRemaining(
            child: Consumer<Bottomsheet>(
              builder: (context, provider, _) {
                return IndexedStack(
                  index: provider.selectedButton,
                  children: const [UserScreen(), ChatHistoryScreen()],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<Bottomsheet>(
        builder: (context, provider, _) {
          if (provider.selectedButton != 0) {
            return const SizedBox.shrink();
          }
          return FloatingActionButton(
            shape: const CircleBorder(),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  final TextEditingController nameController =
                      TextEditingController();
                  return AlertDialog(
                    title: const Text("Add User"),
                    content: TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        hintText: "Enter user name",
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          final name = nameController.text.trim();
                          if (name.isNotEmpty) {
                            context.read<Bottomsheet>().addPerson(name);
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("User Added!")),
                            );
                          }
                        },
                        child: const Text("Add"),
                      ),
                    ],
                  );
                },
              );
            },
            backgroundColor: Colors.blue,
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
