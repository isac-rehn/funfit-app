import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/reel_controller.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/update_profile_controller.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/reel_bottom_nav_bar.dart';
import 'package:funfit_app/view/screens/reel_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ThemeController themeController = Get.find();
  final UpdateProfileController controller = Get.find();
  final ReelsController reelController = Get.put(ReelsController());

  final RxBool isEditingName = false.obs;
  final RxBool isEditingUsername = false.obs;
  final RxBool isEditingBio = false.obs;
  final RxBool isEditingImage = false.obs;

  final _storage = GetStorage();
  RxString? profileImage = ''.obs;

  @override
  void initState() {
    super.initState();
    // final String currentUserId = _storage.read("user_id") ?? '';

    controller.nameController.text = _storage.read("name") ?? '';
    controller.usernameController.text = _storage.read("user_name") ?? '';
    controller.bioController.text = _storage.read("bio") ?? '';
    profileImage?.value = _storage.read("profile_image") ?? '';

    reelController.fetchShorts(); // Fetch reels on init
  }

  @override
  Widget build(BuildContext context) {
    print(
        'Profile Screen Build  _storage.read("profile_image"): ${_storage.read("profile_image")}');
    print(
        'Profile Screen Build  _storage.read("profile_image"): ${_storage.read("name")}');
    print(
        'Profile Screen Build  _storage.read("profile_image"): ${_storage.read("user_name")}');
    print(
        'Profile Screen Build  _storage.read("profile_image"): ${_storage.read("bio")}');
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Container(
          color: themeController.selectedTheme.value == ThemeMode.light
              ? AppColors.blackColor.withOpacity(0.04)
              : AppColors.blackColor.withOpacity(0.8),
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.03),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: mediaQuerySize.height * 0.1,
                      width: mediaQuerySize.width * 0.12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.shadowColor,
                      ),
                      child: const Icon(Icons.arrow_back),
                    ),
                    Obx(() {
                      return controller.isEditing.value
                          ? isEditingName.value
                              ? SizedBox(
                                  width: mediaQuerySize.width * 0.3,
                                  child: TextField(
                                    controller: controller.nameController,
                                    decoration: const InputDecoration(
                                        isDense: true,
                                        border: InputBorder.none),
                                  ),
                                )
                              : Row(
                                  children: [
                                    Text(
                                      controller.nameController.text.isEmpty
                                          ? 'Enter your name'
                                          : controller.nameController.text,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.edit, size: 18),
                                      onPressed: () =>
                                          isEditingName.value = true,
                                    ),
                                  ],
                                )
                          : Row(
                              children: [
                                Text(
                                  controller.nameController.text.isEmpty
                                      ? 'Enter your name'
                                      : controller.nameController.text,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            );
                    }),
                    SizedBox(width: mediaQuerySize.width * 0.1),
                  ],
                ),
              ),

              Obx(() {
                return Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    GestureDetector(
                      onTap: controller.isEditing.value
                          ? () => controller.pickImage(context)
                          : null,
                      child: CircleAvatar(
                        radius: mediaQuerySize.width * 0.1,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: NetworkImage(profileImage!.value),
                        child: profileImage!.value.isEmpty
                            ? Icon(
                                Icons.person,
                                size: mediaQuerySize.width * 0.1,
                                color: Colors.grey,
                              )
                            : null,
                      ),
                    ),
                    if (controller.isEditing.value)
                      GestureDetector(
                        onTap: () => controller.pickImage(context),
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.camera_alt, size: 16),
                        ),
                      ),
                  ],
                );
              }),

              SizedBox(height: mediaQuerySize.height * 0.01),

              // Username
              Obx(() {
                return controller.isEditing.value
                    ? isEditingUsername.value
                        ? SizedBox(
                            width: mediaQuerySize.width * 0.3,
                            child: TextField(
                              controller: controller.usernameController,
                              decoration: const InputDecoration(
                                  isDense: true, border: InputBorder.none),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(controller.usernameController.text),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 18),
                                onPressed: () => isEditingUsername.value = true,
                              ),
                            ],
                          )
                    : Text(
                        controller.usernameController.text,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      );
              }),

              SizedBox(height: mediaQuerySize.height * 0.025),

              // Stats
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Obx(() => Text(
                              controller.socialDetail.value?.following
                                      .toString() ??
                                  '0',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )),
                        const Text(
                          'Following',
                          style: TextStyle(color: AppColors.greyColor),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Obx(() => Text(
                              controller.socialDetail.value?.follower
                                      .toString() ??
                                  '0',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )),
                        const Text(
                          'Followers',
                          style: TextStyle(color: AppColors.greyColor),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Obx(() => Text(
                              controller.socialDetail.value?.totalLikesCount
                                      .toString() ??
                                  '0',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )),
                        const Text(
                          'Likes',
                          style: TextStyle(color: AppColors.greyColor),
                        )
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: mediaQuerySize.height * 0.02),

              // Edit profile / Save button + bookmark
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() => GestureDetector(
                        onTap: () async {
                          if (controller.isEditing.value) {
                            await controller.updateProfile(
                              name: controller.nameController.text,
                              username: controller.usernameController.text,
                              bio: controller.bioController.text,
                            );
                            controller.isEditing.value = false;
                            isEditingName.value = false;
                            isEditingUsername.value = false;
                            isEditingBio.value = false;
                          } else {
                            controller.isEditing.value = true;
                          }
                        },
                        child: Container(
                          height: mediaQuerySize.height * 0.05.h,
                          width: mediaQuerySize.width * 0.3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            border: Border.all(color: AppColors.greyColor),
                          ),
                          child: Center(
                            child: Text(
                              controller.isEditing.value
                                  ? 'Save'
                                  : 'Edit profile',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      )),
                ],
              ),

              SizedBox(height: mediaQuerySize.height * 0.02),

              // Bio
              Obx(() {
                return controller.isEditing.value
                    ? isEditingBio.value
                        ? SizedBox(
                            width: mediaQuerySize.width * 0.6,
                            child: TextField(
                              controller: controller.bioController,
                              maxLines: null,
                              decoration: const InputDecoration(
                                  isDense: true, border: InputBorder.none),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                controller.bioController.text.isEmpty
                                    ? 'Tap to add bio'
                                    : controller.bioController.text,
                                style:
                                    const TextStyle(color: AppColors.greyColor),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 18),
                                onPressed: () => isEditingBio.value = true,
                              ),
                            ],
                          )
                    : Text(
                        controller.bioController.text.isEmpty
                            ? 'Tap to add bio'
                            : controller.bioController.text,
                        style: const TextStyle(color: AppColors.greyColor),
                      );
              }),

              SizedBox(height: mediaQuerySize.height * 0.01),

              const Divider(
                color: AppColors.greyColor,
                thickness: 0.5,
              ),

              SizedBox(height: mediaQuerySize.height * 0.01),

              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.25),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.table_chart_sharp),
                    Icon(Icons.heart_broken_sharp)
                  ],
                ),
              ),

              SizedBox(height: mediaQuerySize.height * 0.01),

              // Reel Posts Grid
              Expanded(
                child: Obx(() {
                  final currentUserId = reelController.storage.read('user_id');
                  final myReels = reelController.shorts
                      .where((short) => short.userId == currentUserId)
                      .toList();

                  if (myReels.isEmpty) {
                    return const Center(child: Text("No Reels Posted"));
                  }

                  return SingleChildScrollView(
                    child: Wrap(
                      children: List.generate(
                        myReels.length,
                        (index) {
                          final reel = myReels[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: mediaQuerySize.height * 0.001,
                              horizontal: mediaQuerySize.width * 0.0015,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                Get.to(() => const ReelScreen());
                              },
                              child: SizedBox(
                                height: mediaQuerySize.height * 0.23,
                                width: mediaQuerySize.width * 0.31,
                                child: FutureBuilder<Uint8List?>(
                                  future: generateVideoThumbnail(reel.media),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return Container(
                                        color: Colors.grey[300],
                                        child: const Center(
                                            child: CircularProgressIndicator()),
                                      );
                                    } else if (snapshot.hasError ||
                                        snapshot.data == null) {
                                      return Container(
                                        color: Colors.black12,
                                        child: const Center(
                                            child: Icon(Icons.videocam_off)),
                                      );
                                    } else {
                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(3),
                                        child: Image.memory(
                                          snapshot.data!,
                                          fit: BoxFit.cover,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<Uint8List?> generateVideoThumbnail(String videoUrl) async {
  final uint8list = await VideoThumbnail.thumbnailData(
    video: videoUrl,
    imageFormat: ImageFormat.JPEG,
    maxWidth: 128, // Thumbnail width
    quality: 75,
  );
  return uint8list;
}
