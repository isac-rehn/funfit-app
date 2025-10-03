// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/reel_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';

import 'package:funfit_app/view/screens/reel_screen.dart';
import 'package:funfit_app/view/widgets/custom-field.dart';
import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
import 'package:video_player/video_player.dart';

class PlayVideoScreen extends StatefulWidget {
  final String videoPath;
  final int challengeId;

  const PlayVideoScreen({
    super.key,
    required this.videoPath,
    required this.challengeId,
  });

  @override
  State<PlayVideoScreen> createState() => _PlayVideoScreenState();
}

class _PlayVideoScreenState extends State<PlayVideoScreen> {
  late VideoPlayerController videoPlayerController;
  final TextEditingController _descriptionController = TextEditingController();
  final ReelsController reelsController = Get.find<ReelsController>();

  List<String> privacyList = ['public', 'private'];
  String selectedItem = 'public';

  @override
  void initState() {
    super.initState();
    initializeVideoPlayerController();
  }

  initializeVideoPlayerController() async {
    videoPlayerController = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        videoPlayerController.play();
        setState(() {});
      });
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final storage = GetStorage();
    // final currentUserId = storage.read('user_id');s
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          color: Colors.black,
          child: SingleChildScrollView(
            child: Column(
              children: [
                videoPlayerController.value.isInitialized
                    ? SizedBox(
                        height: mediaQuerySize.height,
                        child: Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                videoPlayerController.value.isPlaying
                                    ? videoPlayerController.pause()
                                    : videoPlayerController.play();
                                setState(() {});
                              },
                              child: Center(
                                child: AspectRatio(
                                  aspectRatio:
                                      videoPlayerController.value.aspectRatio,
                                  child: VideoPlayer(videoPlayerController),
                                ),
                              ),
                            ),
                            const Positioned(
                              top: 100,
                              right: 7,
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.speed,
                                    color: AppColors.whiteColor,
                                  ),
                                  Text(
                                    'Speed',
                                    style: TextStyle(
                                      color: AppColors.whiteColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Center(
                              child: Column(
                                children: [
                                  const SizedBox(height: 50),
                                  Container(
                                    height: mediaQuerySize.height * 0.055,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      color: AppColors.blackColor
                                          .withOpacity(0.65),
                                    ),
                                    child: FittedBox(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal:
                                              mediaQuerySize.width * 0.03,
                                          vertical:
                                              mediaQuerySize.height * 0.008,
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.music_note_sharp,
                                              color: AppColors.whiteColor,
                                            ),
                                            SizedBox(
                                              width:
                                                  mediaQuerySize.width * 0.02,
                                            ),
                                            const Text(
                                              'Sounds',
                                              style: TextStyle(
                                                  color: AppColors.whiteColor),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              child: Container(
                                width: mediaQuerySize.width,
                                color: Colors.black,
                                padding: EdgeInsets.symmetric(
                                  horizontal: mediaQuerySize.width * 0.025,
                                  vertical: mediaQuerySize.height * 0.01,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomField(
                                      controller: _descriptionController,
                                      textColor: AppColors.whiteColor,
                                      borderColor: Colors.transparent,
                                      color: AppColors.blackColor,
                                      text: 'Add a caption',
                                    ),
                                    SizedBox(
                                        height: mediaQuerySize.height * 0.01),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: mediaQuerySize.height * 0.08,
                                          width: mediaQuerySize.width * 0.35,
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  mediaQuerySize.width * 0.05),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: AppColors.blackColor,
                                          ),
                                          child: Center(
                                            child: DropdownButton<String>(
                                              isExpanded: true,
                                              iconEnabledColor:
                                                  AppColors.whiteColor,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              dropdownColor:
                                                  AppColors.blackColor,
                                              underline: const SizedBox(),
                                              value: selectedItem,
                                              items: privacyList
                                                  .map((String e) =>
                                                      DropdownMenuItem<String>(
                                                        value: e,
                                                        child: Text(
                                                          e,
                                                          style:
                                                              const TextStyle(
                                                            color: AppColors
                                                                .whiteColor,
                                                          ),
                                                        ),
                                                      ))
                                                  .toList(),
                                              onChanged: (String? value) {
                                                setState(() {
                                                  selectedItem = value!;
                                                });
                                              },
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            final file = File(widget.videoPath);
                                            final caption =
                                                _descriptionController.text
                                                    .trim();

                                            if (caption.isEmpty) {
                                              Get.snackbar('Error',
                                                  'Please enter a caption');
                                              return;
                                            }

                                            try {
                                              Get.dialog(
                                                const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                                barrierDismissible: false,
                                              );

                                              await reelsController.uploadReel(
                                                videoFile: file,
                                                description: caption,
                                                acceptChallengeId: widget
                                                    .challengeId
                                                    .toString(),
                                                type: selectedItem,
                                              );

                                              Get.back(); // Close loader
                                              Get.offAll(
                                                  () => const ReelScreen());
                                            } catch (e) {
                                              Get.back(); // Close loader
                                              Get.snackbar('Error',
                                                  'Failed to post reel');
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  mediaQuerySize.width * 0.07,
                                              vertical:
                                                  mediaQuerySize.height * 0.015,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: Colors.red,
                                            ),
                                            child: const Text(
                                              'Post',
                                              style: TextStyle(
                                                color: AppColors.whiteColor,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    : const Center(child: CircularProgressIndicator()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
