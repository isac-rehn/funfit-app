// challenge_model.dart

import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/baseurl_constants.dart';
import 'package:funfit_app/view/screens/camera_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:intl/intl.dart';

class Challenge {
  final int challengeId;
  final int userId;
  final String userName;
  final String profileImage;
  final String title;
  final String description;
  final String level;
  final String category;
  final int challengeLikes;
  final int challengeDislikes;
  final String? myReaction;
  final DateTime createdAt;
  final RxList<Comment> comments;

  Challenge({
    required this.challengeId,
    required this.userId,
    required this.userName,
    required this.profileImage,
    required this.title,
    required this.description,
    required this.level,
    required this.category,
    required this.challengeLikes,
    required this.challengeDislikes,
    required this.myReaction,
    required this.createdAt,
    required List<Comment> comments,
  }) : comments = comments.obs;

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      userId: json['user_id'] ?? 0,
      challengeId: json['challenge_id'] ?? 0,
      userName: json['user_name'] ?? '',
      profileImage: json['user_media'] ?? '',
      title: json['challenge_name'] ?? '',
      description: json['description'] ?? '',
      level: json['level'] ?? '',
      category: json['category'] ?? '',
      challengeLikes: json['challenge_likes'] ?? 0,
      challengeDislikes: json['challenge_dislikes'] ?? 0,
      myReaction: json['my_reaction'],
      createdAt: DateTime.parse(json['created_at']),
      comments: (json['comments'] as List?)
              ?.map((c) => Comment.fromJson(c))
              .toList() ??
          [],
      // isAccepted:json['is_accepted'] ?? false,
    );
  }
}

class Comment {
  final int commentId;
  final int userId;
  final String username;
  final String? profileImage;
  final String? content;
  final int likeCount;
  final int dislikeCount;
  final String? myReaction;
  final String time;

  Comment({
    required this.commentId,
    required this.userId,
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
      userId: json['comment_user_id'] ?? 0,
      username: json['user'] ?? 'Unknown',
      profileImage: json['media'],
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

class ChallengeController extends GetxController {
  // Base URL for API requests

  var createChallengesUrl = ApiConstants.createChallengesUrl;
  var reactToChallengesUrl = ApiConstants.reactToChallengesUrl;
  var acceptChallengesUrl = ApiConstants.acceptChallengesUrl;
  var addCommentToChallengesPostUrl =
      ApiConstants.addCommentToChallengesPostUrl;

  RxList<Challenge> challenges = <Challenge>[].obs;
  RxList<Challenge> myChallenges = <Challenge>[].obs;

  RxBool isLoading = true.obs;
  RxBool isLoadingMore = false.obs;
  var isAcceptingChallenge = false.obs;
  final storage = GetStorage();

  String? get token => storage.read('token');

  RxInt currentPage = 1.obs;
  RxInt lastPage = 1.obs;

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  String? selectedCategory;
  String? selectedLevel;

  void setCategory(String value) {
    selectedCategory = value;
    update();
  }

  void setLevel(String value) {
    selectedLevel = value;
    update();
  }

  //Public Challenges
  Future<void> fetchChallenges({bool loadMore = false}) async {
    if (loadMore) {
      isLoadingMore(true);
    } else {
      isLoading(true);
    }

    if (loadMore && currentPage.value >= lastPage.value) {
      Get.snackbar('No More Challenges', 'You have reached the last page.');
      isLoading(false);
      isLoadingMore(false);
      return;
    }

    try {
      final response = await http.get(
        Uri.parse(
            "http://192.168.1.6:8000/api/all_challenges?page=$currentPage"),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> challengeData = data['data'];
        lastPage.value = data['last_page'];

        final fetchedChallenges =
            challengeData.map((json) => Challenge.fromJson(json)).toList();

        if (loadMore) {
          challenges.addAll(fetchedChallenges);
        } else {
          challenges.value = fetchedChallenges;
          currentPage.value = 1;
        }
      } else {
        Get.snackbar(
            'Error', 'Failed to load challenges: ${response.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }

  void loadNextPage() {
    if (currentPage.value < lastPage.value && !isLoadingMore.value) {
      currentPage++;
      fetchChallenges(loadMore: true);
    }
  }

  // My Challenges

  Future<void> fetchMyChallanges({bool loadMore = false}) async {
    final token = storage.read('token');

    if (loadMore) {
      isLoadingMore(true);
    } else {
      isLoading(true);
    }
    if (loadMore && currentPage.value >= lastPage.value) {
      Get.snackbar('No More Challenges', 'You have reached the last page.');
      isLoading(false);
      isLoadingMore(false);
      return;
    }

    try {
      final respose = await http.get(
        Uri.parse(
            "http://192.168.1.6:8000/api/my_challenges?page=$currentPage"),
        // Uri.parse("http://192.168.1.35:8000/api/my_challenges"),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (respose.statusCode == 200) {
        final data = json.decode(respose.body);
        final List<dynamic> challengeData = data['data'];
        lastPage.value = data['last_page'];

        final fetchedChallenges =
            challengeData.map((json) => Challenge.fromJson(json)).toList();

        print("Fetched Challenges: $fetchedChallenges");

        if (loadMore) {
          myChallenges.addAll(fetchedChallenges);
        } else {
          myChallenges.value = fetchedChallenges;
          currentPage.value = 1;
        }
      } else {
        Get.snackbar(
            'Error', 'Failed to load challenges: ${respose.statusCode}');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }

  void loadNextPageMyChallenges() {
    // if (currentPage < lastPage && !isLoadingMore.value) {
    //   currentPage++;
    //   fetchMyChallanges(loadMore: true);
    // }
    if (currentPage.value < lastPage.value && !isLoadingMore.value) {
      currentPage++;
      fetchChallenges(loadMore: true);
    }
  }

  Future<void> postChallenge() async {
    // const token = '1|mDwH5Cmx3jOUqPLA3LNZt87hhQLh1md4vizYhxoF029a625c';

    final String title = titleController.text.trim();
    final String description = descriptionController.text.trim();

    if (title.isEmpty ||
        description.isEmpty ||
        selectedCategory == null ||
        selectedLevel == null) {
      Get.snackbar("Error", "Please fill all the fields.");
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(createChallengesUrl),
        // Uri.parse("http://192.168.1.35:8000/api/create_challenge"),
        // Uri.parse("http://127.0.0.1:8000/api/create_challenge"),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "name": titleController.text.trim(),
          "description": descriptionController.text.trim(),
          "category": selectedCategory,
          "fitness_level": selectedLevel,
        }),
      );

      if (response.statusCode == 201) {
        Get.snackbar('Success', 'Challenge posted successfully');
        titleController.clear();
        descriptionController.clear();
        selectedCategory = null;
        selectedLevel = null;
        fetchChallenges();
        update();
      } else {
        final data = jsonDecode(response.body);
        Get.snackbar('Error', data['message'] ?? 'Failed to post challenge');
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong: $e');
    }
  }

  void reactToChallenge(int challengeId, String selectedType) async {
    // const token = '1|mDwH5Cmx3jOUqPLA3LNZt87hhQLh1md4vizYhxoF029a625c';

    try {
      final index = challenges
          .indexWhere((challenge) => challenge.challengeId == challengeId);
      String? currentReaction =
          index != -1 ? challenges[index].myReaction : null;

      String? newReaction;

      if (currentReaction == selectedType) {
        newReaction = null; // Remove the reaction
      } else {
        newReaction = selectedType; // Set the new reaction
      }

      final response = await http.post(
        Uri.parse(reactToChallengesUrl),
        // Uri.parse("http://192.168.1.35:8000/api/like_challenge"),
        // Uri.parse("http://127.0.0.1:8000/api/like_challenge"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'challenge_id': challengeId,
          'type': newReaction,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final updatedChallenge = data['challenge'];

        final index =
            challenges.indexWhere((c) => c.challengeId == challengeId);
        if (index != -1) {
          challenges[index] = Challenge.fromJson(updatedChallenge);
          challenges.refresh();
        }

        final myIndex =
            myChallenges.indexWhere((c) => c.challengeId == challengeId);
        if (myIndex != -1) {
          myChallenges[myIndex] = Challenge.fromJson(updatedChallenge);
          myChallenges.refresh();
        }
      } else {
        print("Error: ${response.body}");
        Get.snackbar("Error", "Failed to react to challenge");
      }
    } catch (e) {
      print("Exception: $e");
      Get.snackbar("Exception", "Something went wrong: $e");
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    selectedCategory = null;
    selectedLevel = null;
    super.onClose();
  }

  Future<void> acceptChallenge(int userId, int challengeId) async {
    // const String apiUrl = "http://192.168.1.32:8000/api/accept_challenge";

    try {
      final response = await http.post(
        Uri.parse(acceptChallengesUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "user_id": userId,
          "challenge_id": challengeId,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        Get.snackbar("Success", data['message']);

        // ✅ Navigate to VideoRecorderScreen with challengeId
        Get.to(() => const VideoRecorder(), arguments: {
          'challengeId': challengeId,
        });
      } else {
        Get.snackbar("Error", data['message']);
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }

  Future<void> addCommentToChallangePost({
    required int challengeId,
    required String description,
  }) async {
    if (description.isEmpty || token == null) {
      Get.snackbar("Error", "Comment cannot be empty or token missing");
      return;
    }
    final index = challenges.indexWhere((p) => p.challengeId == challengeId);
    if (index == -1) {
      Get.snackbar("Error", "Challenge not found");
      return;
    }

    final currentUserId = storage.read('user_id');

    final alreadyCommented = challenges[index]
        .comments
        .any((comment) => comment.userId == currentUserId);

    if (alreadyCommented) {
      Get.snackbar("Notice", "You have already commented on this post");
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(addCommentToChallengesPostUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'challenge_id': challengeId,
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
            userId: currentUserId ?? 0,
            username: storage.read('username') ?? 'You',
            profileImage: storage.read('profileImage'),
            content: description,
            likeCount: 0,
            dislikeCount: 0,
            myReaction: null,
            time: _formatTime(DateTime.now().toIso8601String()),
          );
        }
        final index =
            challenges.indexWhere((p) => p.challengeId == challengeId);
        if (index != -1) {
          challenges[index].comments.insert(0, newComment);
          challenges[index].comments.refresh();
          challenges.refresh();
        }
      } else {
        Get.snackbar("Error", "Failed to add comment");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    }
  }
}
