import 'package:chat_app/auth_page.dart';
import 'package:chat_app/authentication.dart';
import 'package:chat_app/cruds.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

TextEditingController nameController = TextEditingController();
User? user = FirebaseAuth.instance.currentUser;
final ref = FirebaseDatabase.instance.ref().child('users');

class Profile_Page extends StatefulWidget {
  const Profile_Page({super.key});

  @override
  State<Profile_Page> createState() => _Profile_PageState();
}

class _Profile_PageState extends State<Profile_Page> {
  List<Map<String, String>?> messages = [];
  List<Map<String, dynamic>?> users = [];
  Widget label(String text) {
    return Text(text);
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    var data = await Cruds().read();
    var user = await Cruds().readusers();

    setState(() {
      messages = data;
      users = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),

      body: Center(
        child: Column(
          children: [
            label("Update Name"),
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                // Handle update logic here
                String newName = nameController.text;
                final snapshot = await ref.get();

                for (var child in snapshot.children) {
                  if (child.child('UID').value == user?.uid) {
                    await ref.child(child.key!).update({'name': newName});

                    break;
                  }
                }
                nameController.clear();
                SnackBar snackBar = SnackBar(
                  content: Text('Name updated successfully!'),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              },
              child: Text("Update"),
            ),
            ElevatedButton(
              onPressed: () async {
                await Authentication().signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Auth_Page()),
                );
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
