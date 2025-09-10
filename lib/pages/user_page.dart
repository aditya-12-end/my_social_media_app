import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:social_media_app/pages/chatroom_page.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final currentUserid = FirebaseAuth.instance.currentUser!.uid;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 201, 198, 198),
      appBar: AppBar(
        title: Text(
          "U S E R S",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.grey,
        automaticallyImplyLeading: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("Users").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No users yet.'));
          }
          final users = snapshot.data!.docs
              .where((doc) => doc.id != currentUserid)
              .toList();
          return ListView.builder(
            itemCount: users.length,

            itemBuilder: (context, index) {
              final userData = users[index].data() as Map<String, dynamic>;
              final userDoc = users[index];
              final userId = userDoc.id;
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ChatroomPage(
                          reciver: userData['username'],
                          reciverId: userId,
                        );
                      },
                    ),
                  );
                },
                child: Card(
                  color: Colors.grey,
                  elevation: 5,
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    leading: Icon(Icons.person, size: 40),
                    title: Text(
                      userData['username'],
                      style: TextStyle(fontSize: 20),
                    ),
                    subtitle: Text(
                      userData['email'],
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
