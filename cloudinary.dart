import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:chat_app/cruds.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:http/http.dart' as http;

const cloudName = "dcv24beip";
const uploadPreset = "chat_app";
Future<String?> uploadToCloudinary(File imageFile) async {
  

  final uri = Uri.parse(
    "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
  );

  var request = http.MultipartRequest('POST', uri);

  request.fields['upload_preset'] = uploadPreset;

  request.files.add(await http.MultipartFile.fromPath('file', imageFile.path));

  var response = await request.send();

  if (response.statusCode == 200) {
    var responseData = jsonDecode(await response.stream.bytesToString());

    String imageurl = responseData['secure_url'];
    await Cruds().createImageMessage(
      currentUserId: FirebaseAuth.instance.currentUser!.email!,
      imageUrl: imageurl,
    );
  } else {
    print("Upload Failed");
    return null;
  }
}
Future<String?> uploadVideoToCloudinary(File videoFile) async {



  final uri = Uri.parse(
    "https://api.cloudinary.com/v1_1/$cloudName/video/upload",
  );

  var request = http.MultipartRequest(
    'POST',
    uri,
  );

  request.fields['upload_preset'] = uploadPreset;

  request.files.add(
    await http.MultipartFile.fromPath(
      'file',
      videoFile.path,
    ),
  );

  var response = await request.send();

  if (response.statusCode == 200) {

    var responseData =
        jsonDecode(await response.stream.bytesToString());

     String videoUrl = responseData['secure_url'];
    await Cruds().createVideoMessage(
      currentUserId: FirebaseAuth.instance.currentUser!.email!,
      videoUrl: videoUrl,
    );
  }
  else {
    print("Upload Failed");
    return null;
  }


}