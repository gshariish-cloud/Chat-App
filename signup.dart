import 'package:chat_app/cruds.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/authentication.dart';
import 'package:chat_app/chats_page.dart';

class Sign_Up extends StatefulWidget {
  const Sign_Up({super.key});

  @override
  State<Sign_Up> createState() => _Sign_UpState();
}

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
TextEditingController nameController = TextEditingController();

class _Sign_UpState extends State<Sign_Up> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      brightness: Brightness.dark,

      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Sign Up Page")),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/signup.png', height: 200),
                  SizedBox(height: 20),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: "Name"),
                  ),
                  TextField(
                    controller: passwordController,
                    decoration: InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        await Authentication().createUserWithEmailAndPassword(
                          emailController.text,
                          passwordController.text,
                        );
                        Cruds().createuser(
                          emailController.text,
                          nameController.text,
                        );
                        debugPrint("Successfully Signed Up!");
                        emailController.clear();
                        passwordController.clear();
                        nameController.clear();
                        if (mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Chats_Page(),
                            ),
                          );
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error signing in: $e')),
                          );
                        }
                      }
                    },
                    child: Text("Sign Up!"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
