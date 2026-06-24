import 'dart:io';

import 'package:image_picker/image_picker.dart';

final ImagePicker picker = ImagePicker();

Future<File?> pickImage() async {
  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,

    imageQuality: 70,
  );

  if (image == null) return null;

  return File(image.path);
}

Future<File?> pickVideo() async {
  final XFile? video = await picker.pickVideo(source: ImageSource.gallery);

  if (video == null) return null;

  return File(video.path);
}
