import 'dart:convert';
import 'package:funfit_app/controllers/utils/baseurl_constants.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class Post {
  final int postId;
  final String username;
  final String? profileImage;
  final String? content;
  final String time;
  final int totalLikes;
  final int totalDislikes;
  final String? myReaction;
  final RxList<Comment> comments;

  Post({
    required this.postId,
    required this.username,
    required this.profileImage,
    required this.content,
    required this.time,
    required this.totalLikes,
    required this.totalDislikes,
    required this.myReaction,
    required List<Comment> comments,
  }) : comments = comments.obs;

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      postId: json['food_log_id'] ?? 0,
      username: json['user'] ?? 'Unknown',
      profileImage: json['user_media'],
      content: json['description'],
      time: _formatTime(json['created_at']),
      totalLikes: json['total_likes'] ?? 0,
      totalDislikes: json['total_dislikes'] ?? 0,
      myReaction: json['user_reaction'],
      comments: (json['comments'] as List?)
              ?.map((c) => Comment.fromJson(c))
              .toList() ??
          [],
    );
  }
}

class Comment {
  final int commentId;

  final String username;
  final String? profileImage;
  final String? content;
  final int likeCount;
  final int dislikeCount;
  final String? myReaction;
  final String time;

  Comment({
    required this.commentId,
    required this.username,
    required this.profileImage,
    required this.content,
    required this.likeCount,
    required this.dislikeCount,
    this.myReaction,
    required this.time,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      commentId: json['comment_id'] ?? 0,
      username: json['user'] ?? 'Unknown',
      profileImage: json['user_media'],
      content: json['description'],
      likeCount: json['total_likes'] ?? 0,
      dislikeCount: json['total_dislikes'] ?? 0,
      myReaction: json['user_reaction'],
      time: _formatTime(json['created_at']),
    );
  }
}

String _formatTime(String timestamp) {
  final dateTime = DateTime.parse(timestamp);
  return DateFormat('MMM d, h:mm a').format(dateTime);
}

class FoodLogsController extends GetxController {
  //  Api endpoints

  var reactToFoodLogsPostUrl = ApiConstants.reactToFoodLogsPostUrl;
  var reactToFoodLogsPostCommentUrl =
      ApiConstants.reactToFoodLogsPostCommentUrl;
  var createFoodLogsPostUrl = ApiConstants.createFoodLogsPostUrl;
  var addCommentToFoodLogsPostUrl = ApiConstants.addCommentToFoodLogsPostUrl;

  RxList<Post> allPosts = <Post>[].obs;
  RxList<Post> myPosts = <Post>[].obs;
  RxList<Comment> commentList = <Comment>[].obs;

  RxBool isLoading = true.obs;
  RxBool isLoadingMore = false.obs;

  final storage = GetStorage();

  String? get token => storage.read('token');
  String? get userId => storage.read('user_id')?.toString();

  RxInt allPostsCurrentPage = 1.obs;
  RxInt allPostsLastPage = 1.obs;

  RxInt myPostsCurrentPage = 1.obs;
  RxInt myPostsLastPage = 1.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts({bool loadMore = false}) async {
    print('Fetching posts...');

    if (loadMore) {
      isLoadingMore(true);
      allPostsCurrentPage.value++;
    } else {
      isLoading(true);
      allPostsCurrentPage.value = 1;
    }

    try {
      final response = await http.get(
        Uri.parse(
            'http://192.168.1.6:8000/api/all_food_logs?page=${allPostsCurrentPage.value}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final List<dynamic> postList = decoded['data'];
        allPostsLastPage.value = decoded['last_page'];

        final fetchedPosts = postList
            .map((postJson) {
              final post = Post.fromJson(postJson);
              print(
                  'Post ID: ${post.postId}, Username: ${post.username}, Image: ${post.profileImage}');
              return post;
            })
            .toList()
            .cast<Post>();

        if (loadMore) {
          allPosts.addAll(fetchedPosts);
        } else {
          allPosts.value = fetchedPosts;
        }

        if (allPosts.isNotEmpty && allPosts[0].comments.isNotEmpty) {
          print("${allPosts[0].comments[0].commentId}     comment id is");
        }
      }
    } catch (e) {
      print('Error fetching posts: $e');
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }

  Future<void> fetchMyPosts({bool loadMore = false}) async {
    if (loadMore) {
      isLoadingMore(true);
      myPostsCurrentPage.value++;
    } else {
      isLoading(true);
      myPostsCurrentPage.value = 1;
    }

    try {
      final response = await http.get(
        Uri.parse(
            'http://192.168.1.6:8000/api/my_food_logs?page=${myPostsCurrentPage.value}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final List<dynamic> postList = decoded['data'];
        myPostsLastPage.value = decoded['last_page'];

        final fetchedPosts =
            postList.map((post) => Post.fromJson(post)).toList().cast<Post>();
        if (loadMore) {
          myPosts.addAll(fetchedPosts);
        } else {
          myPosts.value = fetchedPosts;
        }
      }
    } catch (e) {
      print('Error fetching my posts: $e');
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }

  void loadNextAllPostsPage() {
    if (allPostsCurrentPage.value < allPostsLastPage.value &&
        !isLoadingMore.value) {
      fetchPosts(loadMore: true);
    } else {
      Get.snackbar('No More Posts', 'You have reached the end.');
    }
  }

  void loadNextMyPostsPage() {
    if (myPostsCurrentPage.value < myPostsLastPage.value &&
        !isLoadingMore.value) {
      fetchMyPosts(loadMore: true);
    } else {
      Get.snackbar('No More Posts', 'You have reached the end of your posts.');
    }
  }

  void reactToPost(int postId, String selectedType) async {
    try {
      final index = allPosts.indexWhere((c) => c.postId == postId);
      String? currentReaction = index != -1 ? allPosts[index].myReaction : null;

      String? newReaction;
      if (currentReaction == selectedType) {
        newReaction = null;
      } else {
        newReaction = selectedType;
      }

      final response = await http.post(
        Uri.parse(reactToFoodLogsPostUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'food_log_id': postId,
          'type': newReaction, // could be 'like', 'dislike', or null
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final updatedPost = data['food_log'];

        if (updatedPost != null) {
          // Update in allPosts
          if (index != -1) {
            allPosts[index] = Post.fromJson(updatedPost);
            allPosts.refresh();
          }

          // Update in myPosts
          final myIndex = myPosts.indexWhere((c) => c.postId == postId);
          if (myIndex != -1) {
            myPosts[myIndex] = Post.fromJson(updatedPost);
            myPosts.refresh();
          }

          Get.snackbar("Success", data['message'] ?? "Reaction updated");
        } else {
          Get.snackbar("Error", "Invalid server response");
        }
      } else {
        print("Error: ${response.body}");
        Get.snackbar("Error", "Failed to react to post");
      }
    } catch (e) {
      print("Exception: $e");
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> reactToComment(int commentId, String selectedType) async {
    print("Sending reaction: $selectedType for commentId: $commentId");

    try {
      for (var post in allPosts) {
        final commentIndex =
            post.comments.indexWhere((c) => c.commentId == commentId);

        if (commentIndex != -1) {
          final comment = post.comments[commentIndex];
          String? currentReaction = comment.myReaction;

          String? newReaction =
              currentReaction == selectedType ? null : selectedType;

          final response = await http.post(
            Uri.parse(reactToFoodLogsPostCommentUrl),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'food_log_comment_id': commentId,
              'type': newReaction,
            }),
          );

          print("Status Code: ${response.statusCode}");
          print("Response Body: ${response.body}");

          if (response.statusCode == 200 || response.statusCode == 201) {
            final data = jsonDecode(response.body);
            final updatedComments = data['food_log']['comments'];

            if (updatedComments != null && updatedComments is List) {
              final updatedCommentList = updatedComments
                  .map<Comment>((c) => Comment.fromJson(c))
                  .toList();

              try {
                final updatedComment = updatedCommentList
                    .firstWhere((c) => c.commentId == commentId);

                post.comments[commentIndex] = updatedComment;
                post.comments.refresh();
                allPosts.refresh();
                return;
              } catch (e) {
                Get.snackbar(
                    "Warning", "Updated comment not found in response list.");
              }
            } else {
              Get.snackbar("Error", "Failed to parse updated comments");
            }
          } else {
            Get.snackbar("Error", "Failed to react to comment");
          }

          return;
        }
      }

      Get.snackbar("Error", "Comment not found in UI list");
    } catch (e) {
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  Future<void> createPost(String description) async {
    if (description.isEmpty || token == null || userId == null) {
      Get.snackbar('Error', 'Missing post content or user credentials');
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(createFoodLogsPostUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'description': description,
          'user_id': userId,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar('Success', 'Post created successfully');
        fetchMyPosts();
        fetchPosts();
      } else {
        Get.snackbar("Error", "Failed to create post");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }

  Future<void> addCommentToPost({
    required int foodLogId,
    required String description,
  }) async {
    if (description.isEmpty || token == null) {
      Get.snackbar("Error", "Comment cannot be empty or token missing");
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(addCommentToFoodLogsPostUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'food_log_id': foodLogId,
          'description': description,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Comment added successfully");

        final jsonData = jsonDecode(response.body);

        Comment newComment;
        final rawComment = jsonData['comment'];

        if (rawComment != null && rawComment is Map<String, dynamic>) {
          newComment = Comment.fromJson(rawComment);
        } else {
          newComment = Comment(
            commentId: DateTime.now().millisecondsSinceEpoch,
            username: storage.read('username') ?? 'You',
            profileImage: storage.read('profileImage'),
            content: description,
            likeCount: 0,
            dislikeCount: 0,
            myReaction: null,
            time: _formatTime(DateTime.now().toIso8601String()),
          );
        }

        final index = allPosts.indexWhere((p) => p.postId == foodLogId);
        if (index != -1) {
          allPosts[index].comments.insert(0, newComment); // Add comment at top
          allPosts[index].comments.refresh();
          allPosts.refresh();
        }

        // Update comment list in myPosts
        final myIndex = myPosts.indexWhere((p) => p.postId == foodLogId);
        if (myIndex != -1) {
          myPosts[myIndex].comments.insert(0, newComment);
          myPosts[myIndex].comments.refresh();
          myPosts.refresh();
        }
      } else {
        Get.snackbar("Error", "Failed to add comment");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }
}
