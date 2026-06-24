import 'package:chat_app/cruds.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

TextEditingController msgcontroller = TextEditingController();
String ID = '1';
int id = 1;
User? user;

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: msgcontroller,
            decoration: InputDecoration(labelText: 'Enter message'),
          ),
          TextButton(
            onPressed: () async {
              ID = id.toString();
              User? user = FirebaseAuth.instance.currentUser;
              await Cruds().create(user!.email, msgcontroller.text);
              id += 1;

              msgcontroller.clear();
              Navigator.pop(context);
            },
            child: Text('Send'),
          ),
        ],
      ),
    );
  }
}
