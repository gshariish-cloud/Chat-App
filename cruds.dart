import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Cruds {
  final FirebaseDatabase database = FirebaseDatabase.instance;

  Future<void> create(String? em, String message) async {
    await database.ref().child("message").push().set({
      "email": em,
      "message": message,
      "type": "text",
    });
  }

  Future<void> createuser(String? u, String name) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    await database.ref().child("users").push().set({
      "email": u,
      "name": name,
      "UID": currentUser.uid,
    });
  }

  Future<void> createImageMessage({
    required String currentUserId,
    required String imageUrl,
  }) async {
    final dbRef = FirebaseDatabase.instance.ref("messages");
    await dbRef.push().set({
      "sender": currentUserId,
      "type": "image",
      "imageUrl": imageUrl,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> createVideoMessage({
    required String currentUserId,
    required String videoUrl,
  }) async {
    final dbRef = FirebaseDatabase.instance.ref("videomessages");
    await dbRef.push().set({
      "sender": currentUserId,
      "type": "video",
      "videoUrl": videoUrl,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<List<Map<String, String>>> read() async {
    final event = await database.ref().child("message").once();
    final data = event.snapshot.value;

    if (data == null) return [];

    final map = Map<String, dynamic>.from(data as Map);

    return map.entries.map((entry) {
      final value = Map<String, dynamic>.from(entry.value as Map);
      return {
        "email": value["email"].toString(),
        "message": value["message"].toString(),
        "type": "text",
      };
    }).toList();
  }

  Future<List<Map<String, String>>> readImageMessages() async {
    final event = await database.ref().child("messages").once();
    final data = event.snapshot.value;

    if (data == null) return [];

    final map = Map<String, dynamic>.from(data as Map);

    return map.entries.map((entry) {
      final value = Map<String, dynamic>.from(entry.value as Map);
      return {
        "email": value["sender"].toString(),
        "message": value["imageUrl"].toString(),
        "type": "image",
      };
    }).toList();
  }

  Future<List<Map<String, dynamic>>> readVideos() async {
    DatabaseReference ref = FirebaseDatabase.instance.ref("videomessages");

    DataSnapshot snapshot = await ref.get();
    if (snapshot.value == null) return [];

    final video = Map<String, dynamic>.from(snapshot.value as Map);
    return video.entries.map((entry) {
      final value = Map<String, dynamic>.from(entry.value as Map);
      return {
        "email": value["sender"].toString(),
        "message": value["videoUrl"].toString(),
        "type": "video",
      };
    }).toList();
  }

  Future<List<Map<String, dynamic>>> readusers() async {
    final ref = database.ref("users");
    final snapshot = await ref.get();

    if (!snapshot.exists) return [];

    final data = snapshot.value as Map;

    return data.entries.map((e) {
      return Map<String, dynamic>.from(e.value as Map);
    }).toList();
  }
}
