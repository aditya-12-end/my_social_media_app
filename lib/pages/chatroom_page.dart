import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:social_media_app/components/myBuilder.dart';
import 'package:social_media_app/services/chat/chat_room.dart';

class ChatroomPage extends StatelessWidget {
  final String reciver;
  final String reciverId;

  ChatroomPage({super.key, required this.reciver, required this.reciverId});

  final currentUserid = FirebaseAuth.instance.currentUser!.uid;
  final TextEditingController message = TextEditingController();

  void chatCreate() async {
    if (message.text.trim().isEmpty) return;

    await ChatRoom().createChat(message.text.trim(), reciverId, reciver);

    message.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 201, 198, 198),
      appBar: AppBar(
        backgroundColor: Colors.grey,
        actions: [
          Icon(Icons.person, size: 40),
          Padding(
            padding: const EdgeInsets.only(right: 280.0),
            child: Text(reciver, style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Mybuilder(
              currentUserId: currentUserid,
              reciverId: reciverId,
            ),
          ),

          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: message,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      hintText: 'Write a message',
                      fillColor: const Color.fromARGB(255, 163, 160, 160),
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: chatCreate,
                  icon: const Icon(Icons.send, color: Colors.blue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
