import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String senderId;
  final String username;
  final String message;
  final Timestamp timestamp;
  Post({
    required this.senderId,
    required this.message,
    required this.timestamp,
    required this.username
  });
  Map<String, dynamic> toMap() {
    return {'senderId': senderId, 'message': message, 'timestamp': timestamp,'username':username};
  }
}
