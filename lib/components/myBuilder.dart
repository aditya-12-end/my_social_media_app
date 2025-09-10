import 'package:cloud_firestore/cloud_firestore.dart'
    show QuerySnapshot, FirebaseFirestore;
import 'package:flutter/material.dart';

class Mybuilder extends StatelessWidget {
  final String currentUserId;
  final String reciverId;
  const Mybuilder({
    super.key,
    required this.currentUserId,
    required this.reciverId,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("chatRoom")
          .orderBy("timestamp", descending: false)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final messages = snapshot.data!.docs;

        return ListView.builder(
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final messageData = messages[index].data() as Map<String, dynamic>;

            if ((messageData['senderId'] == currentUserId &&
                    messageData['reciverId'] == reciverId) ||
                (messageData['senderId'] == reciverId &&
                    messageData['reciverId'] == currentUserId)) {
              final isMe = messageData['senderId'] == currentUserId;

              return Align(
                alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isMe ? Colors.blue : Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    messageData['message'] ?? '',
                    style: TextStyle(color: isMe ? Colors.white : Colors.black12),
                  ),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        );
      },
    );
  }
}
