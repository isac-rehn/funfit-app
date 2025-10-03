// import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TabControllerX extends GetxController {
  var selectedIndex = 0.obs;
  // var posts = <Map<String, dynamic>>[].obs;
  // var loading = false.obs;

  // var loadingComments = <String, bool>{}.obs;
  // final Map<String, List<Map<String, dynamic>>> commentsCache = {};
  // final TextEditingController commentController = TextEditingController();
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // final String currentUserId ="user123";

  // void changeIndex(int index) => selectedIndex.value = index;

  // Future<void> getPostsController() async {
  //   loading.value = true;
  //   final postSnapshot = await _firestore.collection('posts').get();

  //   List<Map<String, dynamic>> fetchedPosts = [];

  //   for (var doc in postSnapshot.docs) {
  //     final postData = doc.data();

  //     fetchedPosts.add({
  //       'id': doc.id,
  //       'username': postData['userName'],
  //       'profileImage': postData['profileImage'],
  //       'content': postData['content'],
  //       'time': postData['time'].toDate().toString(),
  //       'likes': List<String>.from(postData['likes'] ?? []),
  //       'dislikes': List<String>.from(postData['disLike'] ?? []),
  //     });
  //   }

  //   posts.assignAll(fetchedPosts);
  //   loading.value = false;
  // }

  // Future<void> loadComments(String postId) async {
  //   loadingComments[postId] = true;

  //   final commentsSnapshot = await _firestore
  //       .collection('posts')
  //       .doc(postId)
  //       .collection('comments')
  //       .get();

  //   final comments = commentsSnapshot.docs.map((doc) {
  //     final comment = doc.data();
  //     return {
  //       'username': comment['userName'],
  //       'profileImage': comment['userImage'],
  //       'content': comment['content'],
  //       'time': comment['time'].toDate().toString(),
  //       'likes': List<String>.from(comment['like'] ?? []),
  //       'dislikes': List<String>.from(comment['disLike'] ?? []),
  //     };
  //   }).toList();

  //   commentsCache[postId] = comments;
  //   loadingComments[postId] = false;
  // }

  // Future<void> postComment(
  //     String postId, String userName, String userImage) async {
  //   if (commentController.text.trim().isEmpty) return;

  //   await _firestore
  //       .collection('posts')
  //       .doc(postId)
  //       .collection('comments')
  //       .add({
  //     'userName': userName,
  //     'userImage': userImage,
  //     'content': commentController.text.trim(),
  //     'time': DateTime.now(),
  //     'like': [],
  //     'disLike': [],
  //   });

  //   commentController.clear();
  //   await loadComments(postId);
  // }

  // Future<void> likePost(String postId) async {
  //   final docRef = _firestore.collection('posts').doc(postId);
  //   final doc = await docRef.get();

  //   if (!doc.exists) return;

  //   List<String> likes = List<String>.from(doc['likes'] ?? []);
  //   List<String> dislikes = List<String>.from(doc['disLike'] ?? []);

  //   if (likes.contains(currentUserId)) {
  //     likes.remove(currentUserId);
  //   } else {
  //     likes.add(currentUserId);
  //     dislikes.remove(currentUserId);
  //   }

  //   await docRef.update({'likes': likes, 'disLike': dislikes});

  //   // Update locally without full reload
  //   final index = posts.indexWhere((p) => p['id'] == postId);
  //   if (index != -1) {
  //     posts[index]['likes'] = likes;
  //     posts[index]['dislikes'] = dislikes;
  //     posts.refresh(); // Trigger UI update
  //   }
  // }

  // Future<void> dislikePost(String postId) async {
  //   final docRef = _firestore.collection('posts').doc(postId);
  //   final doc = await docRef.get();

  //   if (!doc.exists) return;

  //   List<String> likes = List<String>.from(doc['likes'] ?? []);
  //   List<String> dislikes = List<String>.from(doc['disLike'] ?? []);

  //   if (dislikes.contains(currentUserId)) {
  //     dislikes.remove(currentUserId);
  //   } else {
  //     dislikes.add(currentUserId);
  //     likes.remove(currentUserId);
  //   }

  //   await docRef.update({'likes': likes, 'disLike': dislikes});

  //   // Update locally without full reload
  //   final index = posts.indexWhere((p) => p['id'] == postId);
  //   if (index != -1) {
  //     posts[index]['likes'] = likes;
  //     posts[index]['dislikes'] = dislikes;
  //     posts.refresh();
  //   }
  // }
}
