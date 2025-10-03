import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/baseurl_constants.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class UserProfileModel {
  int id;
  String name;
  String? username;
  String? bio;
  String? profileImage;

  UserProfileModel({
    required this.id,
    required this.name,
    this.username,
    this.bio,
    this.profileImage,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      name: json['name'],
      username: json['username'] ?? json['user_name'],
      bio: json['description'] ?? json['bio'],
      profileImage: json['media'],
    );
  }
}

class SocialDetail {
  final int totalLikesCount;
  final int follower;
  final int following;

  SocialDetail({
    required this.totalLikesCount,
    required this.follower,
    required this.following,
  });

  factory SocialDetail.fromJson(Map<String, dynamic> json) {
    return SocialDetail(
      totalLikesCount: json['total_likes_count'],
      follower: json['follower'],
      following: json['following'],
    );
  }
}

class UpdateProfileController extends GetxController {
  // Api Endpoints
  var fetchSocialDetailUrl = ApiConstants.fetchSocialDetailUrl;
  var updateProfileUrl = ApiConstants.updateProfileUrl;

  var user = Rxn<UserProfileModel>();
  var isEditing = false.obs;
  final storage = GetStorage();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final bioController = TextEditingController();
  final ImagePicker picker = ImagePicker();
  Rx<File?> profileImage = Rx<File?>(null);
  Rxn<SocialDetail> socialDetail = Rxn<SocialDetail>();

  String? get token => storage.read('token');
  int? get userId => storage.read('user_id');

  @override
  void onInit() {
    super.onInit();
    loadInitialProfile();
    fetchSocialDetail();
  }

  void loadInitialProfile() {
    final name = storage.read('name') ?? 'Your Name';
    final userBio = storage.read('bio') ?? '';
    final username = storage.read('user_name') ?? '';
    final media = storage.read('media');

    nameController.text = name;
    usernameController.text = username;
    bioController.text = userBio;

    user.value = UserProfileModel(
      id: userId ?? 0,
      name: name,
      username: username,
      bio: userBio,
      profileImage: media,
    );
  }

  Future<void> pickImage(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Take Photo Button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      Navigator.of(ctx).pop();
                      final picked =
                          await picker.pickImage(source: ImageSource.camera);
                      if (picked != null) {
                        profileImage.value = File(picked.path);
                      }
                    },
                    icon: const Icon(Icons.camera_alt,
                        size: 24, color: Colors.white),
                    label: const Text('Take Photo'),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: MediaQuery.of(context).size.width * 0.05,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      Navigator.of(ctx).pop();
                      final picked =
                          await picker.pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        profileImage.value = File(picked.path);
                      }
                    },
                    icon: const Icon(Icons.photo_library,
                        size: 24, color: Colors.white),
                    label: const Text('Gallery'),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: MediaQuery.of(context).size.width * 0.05,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> fetchSocialDetail() async {
    final url = Uri.parse('http://192.168.1.6:8000/api//social_detail');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        socialDetail.value = SocialDetail.fromJson(jsonData);
      } else {
        throw Exception('Failed to load social detail');
      }
    } catch (e) {
      print("SocialDetail error: $e");
    }
  }

  Future<void> updateProfile({
    required String name,
    required String username,
    required String bio,
  }) async {
    final url = Uri.parse("http://192.168.1.6:8000/api/update_profile");

    var request = http.MultipartRequest('POST', url)
      ..headers['Authorization'] = 'Bearer $token'
      ..fields['name'] = name
      ..fields['username'] = username
      ..fields['description'] = bio;

    print("Sending request with data:");
    print("Name: $name");
    print("Username: $username");
    print("Bio: $bio");

    if (profileImage.value != null) {
      print("Profile Image: ${profileImage.value!.path}");
      request.files.add(await http.MultipartFile.fromPath(
        'media',
        profileImage.value!.path,
        filename: profileImage.value!.path.split('/').last,
      ));
    } else {
      print("No profile image selected.");
    }

    try {
      var response = await request.send();
      final respStr = await response.stream.bytesToString();

      print("Response received: $respStr");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(respStr);
        final updatedUser =
            UserProfileModel.fromJson(jsonData['user'] ?? jsonData);

        print(
            "Updated User data ---------------------------------------------");
        print("Updated User Profile: ${updatedUser.profileImage}");
        print("Updated User Profile: ${updatedUser.name}");
        print("Updated User Profile: ${updatedUser.username}");
        print("Updated User Profile: ${updatedUser.bio}");

        user.value = updatedUser;
        Get.snackbar('Success', 'Profile updated successfully');
        isEditing.value = false;

        storage.write('name', updatedUser.name);
        storage.write('user_name', updatedUser.username);
        storage.write('bio', updatedUser.bio);
        storage.write('profile_image', updatedUser.profileImage);

        print('Updated Profile Image URL: ${updatedUser.profileImage}');
      } else {
        Get.snackbar('Error', 'Failed to update profile');
        print('Failed to update profile. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("Update error: $e");
      Get.snackbar('Error', 'Something went wrong');
    }
  }
}
