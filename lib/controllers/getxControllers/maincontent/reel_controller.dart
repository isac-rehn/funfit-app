// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:io';

import 'package:funfit_app/controllers/utils/baseurl_constants.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:path/path.dart';

class ShortModel {
  final int id;
  final String media;
  final String description;
  final int userId;
  final String userMedia;
  final String? userName;
  final String? relation;
  final int pointsAwarded;
  int likes;
  final int dislikes;
  String? myReaction;
  final DateTime createdAt;

  ShortModel({
    required this.id,
    required this.media,
    required this.description,
    required this.userId,
    required this.userMedia,
    this.userName,
    this.relation,
    required this.pointsAwarded,
    required this.likes,
    required this.dislikes,
    this.myReaction,
    required this.createdAt,
  });

  factory ShortModel.fromJson(Map<String, dynamic> json) {
    return ShortModel(
      id: json['id'],
      media: json['media'],
      description: json['description'],
      userId: json['user_id'],
      userMedia: json['user_media'],
      userName: json['user_name'],
      relation: json['relation'],
      pointsAwarded: json['points_awarded'],
      likes: json['likes'],
      dislikes: json['dislikes'],
      myReaction: json['my_reaction'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class ReelsController extends GetxController {
  // Api Endpoints
  var getShortsUrl = ApiConstants.getsShortsUrl;
  var likeShortsUrl = ApiConstants.likeShortsUrl;
  var uploadReelsUrl = ApiConstants.uploadReelsUrl;

  var shorts = <ShortModel>[].obs;
  var isLoading = true.obs;
  var hasMore = true.obs;
  var isUploading = false.obs;

  String? nextPageLink;
  bool isFetchingMore = false;
  final storage = GetStorage();
  String? get token => storage.read('token');
  final RxSet<int> expandedDescriptions = <int>{}.obs;

  @override
  void onInit() {
    fetchShorts();
    super.onInit();
  }

  void toggleDescriptionExpanded(int id) {
    if (expandedDescriptions.contains(id)) {
      expandedDescriptions.remove(id);
    } else {
      expandedDescriptions.add(id);
    }
  }

  Future<void> fetchShorts({bool isNextPage = false}) async {
    if (isNextPage && (nextPageLink == null || isFetchingMore)) return;

    try {
      if (!isNextPage) isLoading.value = true;
      isFetchingMore = true;

      final url = isNextPage ? nextPageLink! : getShortsUrl;

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        late final Map<String, dynamic> data;
        try {
          data = jsonDecode(response.body);
        } catch (e) {
          print("JSON decoding error: $e");
          return;
        }

        final List<dynamic> shortsData = data['short'];

        final newShorts = shortsData
            .map((e) {
              try {
                return ShortModel.fromJson(e);
              } catch (err) {
                print("ShortModel parsing failed: $err\nData: $e");
                return null;
              }
            })
            .whereType<ShortModel>()
            .toList();

        if (isNextPage) {
          shorts.addAll(newShorts);
        } else {
          shorts.value = newShorts;
        }

        nextPageLink = data['next_page_link'];
        hasMore.value = nextPageLink != null;
      } else {
        print("Failed to load shorts. Code: ${response.statusCode}");
      }
    } on TimeoutException catch (_) {
      print("Request to $url timed out.");
    } catch (e) {
      print("Fetch error: $e");
    } finally {
      isFetchingMore = false;
      isLoading.value = false;
    }
  }

  Future<void> updateLikeTypeInBackend(int id, String? type) async {
    // const url = "http://192.168.1.32:8000/api/like_accepted_challenge";
    final storage = GetStorage();
    final token = storage.read('token');

    try {
      final response = await http.post(
        Uri.parse(likeShortsUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'accept_challenge_id': id,
          'type': type,
        }),
      );

      if (response.statusCode != 200) {
        print("Like update failed: ${response.body}");
      }
    } catch (e) {
      print("Error updating like: $e");
    }
  }

  void toggleLike(int shortId) {
    int index = shorts.indexWhere((element) => element.id == shortId);
    if (index == -1) return;

    ShortModel short = shorts[index];

    int currentLikes = short.likes;
    String? currentReaction = short.myReaction;
    String? newReaction;

    if (currentReaction == 'like') {
      currentLikes = currentLikes > 0 ? currentLikes - 1 : 0;
      newReaction = null;
    } else {
      currentLikes = currentLikes + 1;
      newReaction = 'like';
    }

    shorts[index] = ShortModel(
      id: short.id,
      media: short.media,
      description: short.description,
      userId: short.userId,
      userMedia: short.userMedia,
      userName: short.userName,
      relation: short.relation,
      pointsAwarded: short.pointsAwarded,
      likes: currentLikes,
      dislikes: short.dislikes,
      myReaction: newReaction,
      createdAt: short.createdAt,
    );

    shorts.refresh();

    updateLikeTypeInBackend(shortId, newReaction);
  }

  Future<void> uploadReel({
    required File videoFile,
    required String description,
    required String acceptChallengeId,
    required String type,
  }) async {
    isUploading.value = true;

    try {
      print("📤 Starting reel upload...");
      print("🎞 Video File: ${videoFile.path}");
      print("📝 Description: $description");
      print("🆔 Challenge ID: $acceptChallengeId");
      print("📣 Type: $type");
      print("🔐 Token: $token");

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(uploadReelsUrl),
      );

      request.fields['challenge_id'] = acceptChallengeId;
      request.fields['description'] = description;
      request.fields['type'] = type;

      request.headers['Authorization'] = 'Bearer $token';

      // Add video file
      request.files.add(
        await http.MultipartFile.fromPath('media', videoFile.path),
      );

      print("📦 Fields: ${request.fields}");
      print("📂 Files: ${request.files.map((f) => f.filename).toList()}");

      var response = await request.send();
      final res = await http.Response.fromStream(response);
      final data = json.decode(res.body);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          data['success'] == true) {
        final reel = ShortModel.fromJson(data['data']);
        shorts.insert(0, reel);
        shorts.refresh();

        print('✅ Upload Success - Response: ${res.body}');
        Get.snackbar("Upload Successful", "Your reel was posted!");
      } else {
        print("❌ Upload Failed (${response.statusCode}): ${res.body}");
        Get.snackbar(
            "Upload Failed", data['message'] ?? "Unknown error occurred");
      }
    } catch (e) {
      print('❗ Exception during upload: $e');
      Get.snackbar("Upload Failed", "Error: $e");
    } finally {
      isUploading.value = false;
    }
  }
}
