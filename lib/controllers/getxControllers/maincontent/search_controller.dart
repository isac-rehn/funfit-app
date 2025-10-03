import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchReelController extends GetxController {
  RxList<ReelModel> reels = <ReelModel>[].obs;
  RxBool isLoading = false.obs;

  Future<void> fetchReels(String query) async {
    isLoading.value = true;

    final response = await http.post(
      Uri.parse('http://192.168.1.6:8000/api/search_videos'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'search': query}),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final List data = jsonData['data']['data'];

      reels.value = data.map((e) => ReelModel.fromJson(e)).toList();
    } else {
      Get.snackbar('Error', 'Failed to fetch reels');
    }

    isLoading.value = false;
  }
}

class ReelModel {
  final String thumbnail;
  final String username;
  final String createdAt;

  ReelModel(
      {required this.thumbnail,
      required this.username,
      required this.createdAt});

  factory ReelModel.fromJson(Map<String, dynamic> json) {
    return ReelModel(
      thumbnail: json['thumbnail'] ?? '', // adjust to match your API fields
      username: json['user']['name'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
