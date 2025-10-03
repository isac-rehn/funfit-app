// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/viewall_widget.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:video_player/video_player.dart';

import '../../controllers/getxControllers/theme_controller.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final Rx<VideoPlayerController?> videoPlayerController =
      Rx<VideoPlayerController?>(null);
  RxBool isPlaying = false.obs;
  RxBool isPlayButtonVisible = true.obs;
  ThemeController themeController = Get.find();

  final GetStorage storage = GetStorage();
  RxString? profileImage = ''.obs;

  @override
  void initState() {
    super.initState();
    initializeVideoPlayerController();
    profileImage?.value = storage.read("profile_image") ?? '';
  }

  initializeVideoPlayerController() async {
    var controller = VideoPlayerController.asset('assets/videos/v.mp4');
    await controller.initialize();
    videoPlayerController.value = controller;
  }

  @override
  void dispose() {
    super.dispose();
    videoPlayerController.value?.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              SizedBox(
                height: mediaQuerySize.height * 0.01,
              ),
              Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.05),
                  child: CommonAppBar(
                    isProfileImage: true,
                    title: 'Guides',
                    profileImagePath: profileImage?.value,
                  )),
              SizedBox(
                height: mediaQuerySize.height * 0.03,
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.06,
                    vertical: mediaQuerySize.height * 0.04),
                width: mediaQuerySize.width,
                decoration: BoxDecoration(
                    color: themeController.selectedTheme.value == ThemeMode.dark
                        ? AppColors.blackColor
                        : AppColors.whiteColor,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25))),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      ViewAllWidget(
                        text: 'Recommended Meal',
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            SizedBox(
                                width: mediaQuerySize.width,
                                height: mediaQuerySize.height * 0.23,
                                child: Image.asset(
                                    fit: BoxFit.cover,
                                    'assets/images/boiled_eggs.png')),
                            Positioned(
                              bottom: 0,
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: Container(
                                  width: mediaQuerySize.width,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: mediaQuerySize.width * 0.04,
                                      vertical: mediaQuerySize.height * 0.01),
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(
                                          // bottomLeft: Radius.circular(15),
                                          // bottomRight: Radius.circular(15),
                                          ),
                                      color: AppColors.blackColor
                                          .withOpacity(0.8)),
                                  child: const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Nut Butter Toast With Boiled Eggs',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.whiteColor),
                                      ),
                                      Text(
                                        '1648kcl',
                                        style: TextStyle(
                                            color: AppColors.whiteColor),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      ViewAllWidget(
                        text: 'Workout Videos',
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                            children: List.generate(
                          5,
                          (index) => Container(
                            margin: EdgeInsets.only(
                                right: mediaQuerySize.width * 0.025),
                            height: mediaQuerySize.height * 0.25,
                            width: mediaQuerySize.width * 0.8,
                            padding: EdgeInsets.symmetric(
                                horizontal: mediaQuerySize.width * 0.04,
                                vertical: mediaQuerySize.height * 0.02),
                            decoration: BoxDecoration(
                                image: const DecorationImage(
                                  fit: BoxFit.cover,
                                  image:
                                      AssetImage('assets/images/Challengs.png'),
                                ),
                                borderRadius: BorderRadius.circular(15)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: mediaQuerySize.width * 0.35,
                                  child: AppTextstyles().simpleText(
                                      height: 1.1,
                                      text: 'Lower Body Training',
                                      textSize: 21,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.whiteColor),
                                ),
                                SizedBox(
                                  height: mediaQuerySize.height * 0.015,
                                ),
                                Container(
                                  width: mediaQuerySize.width * 0.25,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: mediaQuerySize.width * 0.01,
                                      vertical: mediaQuerySize.height * 0.012),
                                  decoration: BoxDecoration(
                                      color:
                                          themeController.selectedTheme.value ==
                                                  ThemeMode.dark
                                              ? AppColors.blackColor
                                                  .withOpacity(0.7)
                                              : AppColors.whiteColor
                                                  .withOpacity(0.7),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: FittedBox(
                                    child: Row(
                                      children: [
                                        const Icon(Icons.whatshot),
                                        SizedBox(
                                          width: mediaQuerySize.width * 0.01,
                                        ),
                                        AppTextstyles().simpleText(
                                          text: '500 Kcal',
                                          textSize: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: mediaQuerySize.height * 0.01,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: mediaQuerySize.width * 0.22,
                                      padding: EdgeInsets.symmetric(
                                          horizontal:
                                              mediaQuerySize.width * 0.015,
                                          vertical:
                                              mediaQuerySize.height * 0.011),
                                      decoration: BoxDecoration(
                                          color: themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.dark
                                              ? AppColors.blackColor
                                                  .withOpacity(0.7)
                                              : AppColors.whiteColor
                                                  .withOpacity(0.7),
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: FittedBox(
                                        child: Row(
                                          children: [
                                            const Icon(
                                                Icons.access_time_filled_sharp),
                                            SizedBox(
                                              width:
                                                  mediaQuerySize.width * 0.01,
                                            ),
                                            AppTextstyles().simpleText(
                                              text: '50 Min',
                                              textSize: 14,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: mediaQuerySize.height * 0.06,
                                      width: mediaQuerySize.width * 0.14,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.primaryColor,
                                      ),
                                      child: const Icon(
                                        Icons.play_arrow,
                                        color: AppColors.whiteColor,
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        )),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Challenge Tutorial Guide',
                          style: TextStyle(
                              fontWeight: FontWeight.normal,
                              color: AppColors.greyColor,
                              fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      Obx(() {
                        return Container(
                          width: mediaQuerySize.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: videoPlayerController
                                      .value?.value.isInitialized ??
                                  false
                              ? Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                          15), // Ensures rounded corners
                                      child: GestureDetector(
                                        onTap: () {
                                          isPlayButtonVisible.value =
                                              !isPlayButtonVisible.value;
                                        },
                                        child: FittedBox(
                                          fit: BoxFit
                                              .contain, // Ensures the video fits inside the container
                                          child: SizedBox(
                                            width: videoPlayerController
                                                .value?.value.size.width,
                                            height: videoPlayerController
                                                .value?.value.size.height,
                                            child: VideoPlayer(
                                                videoPlayerController.value!),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Container(
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.black),
                                          child: isPlayButtonVisible.value
                                              ? IconButton(
                                                  onPressed: () {
                                                    videoPlayerController
                                                                .value
                                                                ?.value
                                                                .isPlaying ??
                                                            false
                                                        ? videoPlayerController
                                                            .value
                                                            ?.pause()
                                                        : videoPlayerController
                                                            .value
                                                            ?.play();
                                                    videoPlayerController
                                                                .value
                                                                ?.value
                                                                .isPlaying ??
                                                            false
                                                        ? isPlaying.value = true
                                                        : isPlaying.value =
                                                            false;
                                                    isPlayButtonVisible.value =
                                                        !isPlayButtonVisible
                                                            .value;
                                                  },
                                                  icon: Icon(
                                                    size: 40,
                                                    isPlaying.value
                                                        ? Icons.pause
                                                        : Icons
                                                            .play_arrow_outlined,
                                                    color: AppColors.whiteColor,
                                                  ))
                                              : const SizedBox()),
                                    )
                                  ],
                                )
                              : const Center(
                                  child:
                                      CircularProgressIndicator()), // Wrap in Center
                        );
                      })
                    ],
                  ),
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
