import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_media_app/models/chat.dart';
class ChatRoom {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> createChat(
    String message,
    String reciverId,
    String reciverUsername,
  ) async {
    final senderId = _auth.currentUser!.uid;
    final Timestamp timestamp = Timestamp.now();
    final senderUsername = _auth.currentUser!.displayName ?? "Unknown";
    Chat newChat = Chat(
      message: message,
      timestamp: timestamp,
      senderId: senderId,
      senderUsername: senderUsername,
      reciverId: reciverId,
      reciverUsername: reciverUsername,
    );
    await _firestore.collection("chatRoom").add(newChat.toMap());
  }

Stream<QuerySnapshot> getChats(String currentUserId, String reciverId) {
    return _firestore
        .collection("chatRoom")
        .where("participants", arrayContains: currentUserId) 
        .orderBy("timestamp", descending: false)
        .snapshots();
  }
}
