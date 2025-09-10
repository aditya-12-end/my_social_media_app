import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_media_app/models/post.dart';

class PostService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> uploadPost(String message) async {
    final senderId = _auth.currentUser!.uid;
    final Timestamp timestamp = Timestamp.now();
    final username = _auth.currentUser!.displayName;

    Post newPost = Post(
      senderId: senderId,
      message: message,
      timestamp: timestamp,
      username: username!,
    );

    await _firestore.collection("posts").add(newPost.toMap());
  }

  Stream<QuerySnapshot> getPost() {
    return _firestore
        .collection("posts")
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  Future<void> deletePost(String postId) async {
    final currentUserId = _auth.currentUser?.uid;
    if (currentUserId == null) return;

    final postDoc = await _firestore.collection('posts').doc(postId).get();

    if (!postDoc.exists) {
      throw Exception("Post does not exist");
    }

    final postData = postDoc.data() as Map<String, dynamic>;

    if (postData['senderId'] == currentUserId) {
      await _firestore.collection('posts').doc(postId).delete();
    } else {
      throw Exception("You cannot delete someone else's post");
    }
  }
}
