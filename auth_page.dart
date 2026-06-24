import 'package:chat_app/authentication.dart';
import 'package:chat_app/chats_page.dart';
import 'package:chat_app/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

class Auth_Page extends StatefulWidget {
  const Auth_Page({super.key});

  @override
  State<Auth_Page> createState() => _Auth_PageState();
}

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _Auth_PageState extends State<Auth_Page> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      brightness: Brightness.dark,

      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Login Page")),
            body: SingleChildScrollView(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image(
                      image: AssetImage('assets/images/login.png'),
                      height: 200,
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(labelText: "Email"),
                    ),
                    TextField(
                      controller: passwordController,
                      decoration: InputDecoration(labelText: "Password"),
                      obscureText: true,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          await Authentication().signOut();
                          await Authentication().signInWithEmailAndPassword(
                            emailController.text,
                            passwordController.text,
                          );
                          print("Successfuly Logged in!");
                          print(FirebaseAuth.instance.currentUser);
                          emailController.clear();
                          passwordController.clear();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Chats_Page()),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error signing in: $e')),
                          );
                        }
                      },
                      child: Text("Sign In With Email and Password"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Sign_Up()),
                        );
                      },
                      child: Text("Don't have an account? Sign Up"),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
