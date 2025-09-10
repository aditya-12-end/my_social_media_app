import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String senderId;
  final String senderUsername;
  final String reciverId;
  final String reciverUsername;

  final String message;
  final Timestamp timestamp;
  
  Chat({
    required this.senderId,
    required this.message,
    required this.timestamp,
    required this.senderUsername,
    required this.reciverId,
    required this.reciverUsername
  });
  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'message': message,
      'timestamp': timestamp,
      'senderUsername': senderUsername,
      'reciverId':reciverId,
      'reciverUsername':reciverUsername
      
    };
  }
}
