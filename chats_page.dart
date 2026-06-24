import 'package:chat_app/cruds.dart';
import 'package:chat_app/cloudinary.dart';
import 'package:chat_app/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:chat_app/imageupload.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:chat_app/VideoMessage.dart';
import 'dart:io';

User? user;
TextEditingController msgcontroller = TextEditingController();

class Chats_Page extends StatefulWidget {
  const Chats_Page({super.key});

  @override
  State<Chats_Page> createState() => _Chats_PageState();
}

class _Chats_PageState extends State<Chats_Page> {
  List<Map<String, dynamic>?> messages = [];
  List<Map<String, dynamic>?> users = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    List<Map<String, dynamic>?> allMessages = [];
    var user = await Cruds().readusers();
    allMessages.addAll(await Cruds().read());
    allMessages.addAll(await Cruds().readImageMessages());
    allMessages.addAll(await Cruds().readVideos());
    setState(() {
      messages = allMessages;
      users = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    // loadData();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Chats",
          style: TextStyle(
            color: Colors.lightGreenAccent,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 9, 9, 9),
        actions: [
          IconButton(
            icon: Image.network(
              'https://cdn-icons-png.flaticon.com/512/149/149071.png',
              width: 30,
              height: 30,
            ),
            onPressed: () {
              // Handle profile button press
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Profile_Page()),
              );
            },
          ),
        ],
      ),
      body: Container(
        child: ListView.builder(
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            print(message);
            String? messageEmail = message?['email'];

            String? name;

            for (var use in users) {
              if (use?['email'] == messageEmail) {
                name = use?['name'];
                break;
              }
            }

            return Column(
              children: [
                ListTile(
                  title: Text(name ?? "No Name"),
                  subtitle: message?['type'] == 'text'
                      ? Text(message?['message'] ?? '')
                      : null,
                ),
                if (message?['type'] == 'image')
                  Image.network(
                    message?['message'] ?? '',
                    width: 250,
                    height: 250,
                  ),
                if (message?['type'] == 'video')
                  VideoMessage(url: message?['message'] ?? ''),
                const Divider(color: Colors.green, indent: 20, endIndent: 20),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              child: IconButton(
                icon: const Icon(Icons.add),
                onPressed: () async {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return Wrap(
                        children: [
                          ListTile(
                            leading: const Icon(Icons.image),
                            title: const Text("Image"),
                            onTap: () async {
                              final File? selectedImage = await pickImage();
                              print(selectedImage);
                              if (selectedImage != null) {
                                String? imageUrl = await uploadToCloudinary(
                                  selectedImage,
                                );

                                print(imageUrl);
                                print(selectedImage.path);
                                loadData();
                              }
                            },
                          ),

                          ListTile(
                            leading: const Icon(Icons.video_library),
                            title: const Text("Video"),
                            onTap: () async {
                              final File? selectedVideo = await pickVideo();
                              print(selectedVideo);
                              if (selectedVideo != null) {
                                String? videoUrl = await uploadVideoToCloudinary(
                                  selectedVideo,
                                );

                                print(videoUrl);
                                print(selectedVideo.path);
                                loadData();
                              }
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: TextField(
                controller: msgcontroller,
                decoration: InputDecoration(
                  hintText: "Message",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            CircleAvatar(
              radius: 22,
              child: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () async {
                  User? user = FirebaseAuth.instance.currentUser;
                  await Cruds().create(user!.email, msgcontroller.text);

                  msgcontroller.clear();
                  loadData();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
