import 'dart:math';

import 'package:flutter/material.dart';

import 'package:practice_project/controllers/contact_controller.dart';
import 'package:practice_project/widgets/contact_dialog.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.teal,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMenuShown = false;

  loadContact() async {
    await ContactController.getContacts();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadContact();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text("API Contact (${ContactController.contacts.length})"),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: Icon(Icons.add),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        onPressed: () {
          ContactDialog.show(
            context: context,
            isUpdate: false,
            onCreateOrUpdate: () {
              loadContact();
            },
          );
        },
        label: Text("Create"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text("All Contacts", style: TextStyle(fontSize: 25)),
          ),
          SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: ContactController.contacts.length,
              itemBuilder: (context, index) {
                final contacts = ContactController.contacts[index];

                return Card(
                  elevation: 0.2,
                  clipBehavior: Clip.hardEdge,
                  shadowColor: Colors.blue,
                  child: ListTile(
                    tileColor: Colors.white,
                    onLongPress: () {
                      setState(() {
                        isMenuShown = !isMenuShown;
                      });
                    },
                    onTap: () {
                      setState(() {
                        isMenuShown = false;
                      });
                    },
                    leading: CircleAvatar(
                      backgroundColor: index % 2 == 0
                          ? Colors.blue.shade100
                          : Colors.red.shade100,
                      child: Text(
                        contacts.name!.substring(0, 1),
                        style: TextStyle(fontSize: 25),
                      ),
                    ),
                    title: Text(
                      isMenuShown
                          ? "${contacts.name!.substring(0, min(contacts.name!.length, 7))}.."
                          : contacts.name!,
                    ),
                    subtitle: Text(
                      isMenuShown
                          ? "${contacts.phone!.substring(0, min(contacts.phone!.length, 7))}..."
                          : contacts.phone!,
                    ),
                    trailing: isMenuShown
                        ? Wrap(
                            children: [
                              IconButton(
                                color: Colors.red,
                                icon: Icon(Icons.delete, size: 20),
                                onPressed: () {
                                  ContactController.deleteContact(contacts.id!);
                                  loadContact();
                                },
                              ),
                              IconButton(
                                color: Colors.blue,
                                icon: Icon(Icons.edit, size: 20),
                                onPressed: () {
                                  ContactDialog.show(
                                    id: contacts.id,
                                    context: context,
                                    isUpdate: true,
                                    name: contacts.name!,
                                    phone: contacts.phone,
                                    onCreateOrUpdate: () {
                                      loadContact();
                                    },
                                  );
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.cancel_outlined, size: 20),
                                onPressed: () {
                                  setState(() {
                                    isMenuShown = false;
                                  });
                                },
                              ),
                            ],
                          )
                        : IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.phone, size: 20),
                          ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
