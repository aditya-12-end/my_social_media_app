import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:social_media_app/components/my_dismissible.dart';
import 'package:social_media_app/components/my_text_button.dart';
import 'package:social_media_app/components/mydrawer.dart';
import 'package:social_media_app/services/post/post_service.dart';

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  PostService postService = PostService();
  final TextEditingController message = TextEditingController();

  void addPost() {
    if (message.text.trim().isEmpty) return;
    postService.uploadPost(message.text.trim());
    message.clear();
    Navigator.pop(context);
  }

  void seePost() {
    postService.getPost();
  }

  void deletePost(String postId) {
    postService.deletePost(postId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Mydrawer(),
      appBar: AppBar(
        title: Row(
          children: [
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(Icons.list_outlined),
                );
              },
            ),

            Text(
              'P O S T S',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: Colors.grey,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: const Color.fromARGB(255, 201, 198, 198),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey,

        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: const Color.fromARGB(255, 201, 198, 198),
                title: TextField(
                  controller: message,
                  decoration: InputDecoration(
                    hintText: 'Enter new post',
                    filled: true,
                    fillColor: Colors.grey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                actions: [
                  MyTextButton(
                    onPressed: () {
                      addPost();
                    },
                    text: 'Add',
                  ),

                  MyTextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: 'Cancle',
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add, color: Colors.black12),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: postService.getPost(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No posts yet.'));
          }

          final posts = snapshot.data!.docs;

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final postData = posts[index].data() as Map<String, dynamic>;
              final postDoc = posts[index];
              final postId = postDoc.id;
              return Card(
                color: Colors.grey,
                elevation: 5,
                margin: EdgeInsets.all(8),
                child: MyDismissible(
                  postId: postId,
                  onDismissed: (direction) async {
                    await PostService().deletePost(postId);
                  },

                  child: ListTile(
                    title: Text(postData['message'] ?? ''),
                    subtitle: Text(postData['username'] ?? 'Unknown'),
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
