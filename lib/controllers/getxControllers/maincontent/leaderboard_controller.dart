import 'dart:convert';
import 'package:funfit_app/controllers/utils/baseurl_constants.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class LeaderBoardController extends GetxController {
  var leaderboardUrl = ApiConstants.leaderboardUrl;

  var leaderBoardList = <LeaderBoardEntry>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  final storage = GetStorage();

  String? get token => storage.read('token');

  @override
  void onInit() {
    super.onInit();
    fetchLeaderBoardData();
  }

  Future<void> fetchLeaderBoardData() async {
    isLoading(true);
    try {
      final response = await http.get(
        Uri.parse(leaderboardUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print('Status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body)['data'];

        leaderBoardList.value =
            data.map((entry) => LeaderBoardEntry.fromJson(entry)).toList();
        print('Decoded JSON: $data');
      } else {
        errorMessage('Failed to load data');
      }
    } catch (e) {
      errorMessage('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  LeaderBoardEntry? get firstUser =>
      leaderBoardList.isNotEmpty ? leaderBoardList[0] : null;
  LeaderBoardEntry? get secondUser =>
      leaderBoardList.length > 1 ? leaderBoardList[1] : null;
  LeaderBoardEntry? get thirdUser =>
      leaderBoardList.length > 2 ? leaderBoardList[2] : null;

  List<LeaderBoardEntry> get remainingUsers =>
      leaderBoardList.length > 3 ? leaderBoardList.sublist(3) : [];
}

class LeaderBoardEntry {
  final String name;
  final String id;
  final double points;
  final String media;

  LeaderBoardEntry({
    required this.name,
    required this.id,
    required this.points,
    required this.media,
  });

  factory LeaderBoardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderBoardEntry(
      name: json['name'],
      id: json['id']?.toString() ?? '',
      points: (json['points'] as num).toDouble(),
      media: json['media'],
    );
  }
}
