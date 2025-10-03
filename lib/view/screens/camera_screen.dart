// ignore_for_file: library_private_types_in_public_api, deprecated_member_use

import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/screens/play_video_screen.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';

class VideoRecorder extends StatefulWidget {
  const VideoRecorder({super.key});

  @override
  _VideoRecorderState createState() => _VideoRecorderState();
}

class _VideoRecorderState extends State<VideoRecorder> {
  // late List<CameraDescription> cameras;
  // CameraController? controller;
  // String? videoPath;
  VideoPlayerController? videoPlayerController;
  String imagePath = '';

  late int challengeId;

  @override
  void initState() {
    super.initState();
    challengeId = Get.arguments['challengeId'];
    // _initializeCamera();
  }

  // // Initialize the camera
  // Future<void> _initializeCamera() async {
  //   cameras = await availableCameras();
  //   controller = CameraController(cameras[0], ResolutionPreset.high);
  //   await controller!.initialize();
  //   setState(() {});
  // }

  imagePicker(ImageSource source) async {
    XFile? path = await ImagePicker().pickVideo(
      source: source,
    );
    if (path?.path != null) {
      imagePath = path?.path ?? '';

      Get.to(() {
        return PlayVideoScreen(videoPath: imagePath, challengeId: challengeId);
      });
    }
  }

  // // Start video recording
  // Future<void> startRecording() async {
  //   final Directory tempDir = await getTemporaryDirectory();
  //   videoPath = join(tempDir.path, '${DateTime.now()}.mp4');
  //   await controller!.startVideoRecording();
  // }

  // // Stop recording and play the video
  // Future<void> stopRecording() async {
  //   final videoFile = await controller!.stopVideoRecording();
  //   setState(() {
  //     videoPath = videoFile.path;
  //   });
  // }

  // @override
  // void dispose() {
  //   controller?.dispose();
  //   videoPlayerController?.dispose();
  //   super.dispose();
  // }
  ThemeController themeController = Get.find();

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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: mediaQuerySize.height * 0.01,
                ),
                Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: mediaQuerySize.width * 0.05),
                    child: const CommonAppBar(
                      title: 'Challenges',
                    )),
                SizedBox(
                  height: mediaQuerySize.height * 0.03,
                ),
                SizedBox(
                  height: mediaQuerySize.height * 0.01,
                ),
                Expanded(
                    child: Container(
                  width: mediaQuerySize.width,
                  decoration: BoxDecoration(
                      color:
                          themeController.selectedTheme.value == ThemeMode.dark
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25))),
                  child: Column(
                    children: [
                      SizedBox(
                        height: mediaQuerySize.height * 0.1,
                      ),
                      AppTextstyles().simpleText(
                          text: 'Choose Reel Source',
                          fontWeight: FontWeight.bold,
                          textSize: 20),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: mediaQuerySize.width * 0.2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                IconButton(
                                    onPressed: () {
                                      imagePicker(ImageSource.camera);
                                    },
                                    icon: Icon(
                                      size: 70,
                                      Icons.camera_alt,
                                      color:
                                          themeController.selectedTheme.value ==
                                                  ThemeMode.dark
                                              ? AppColors.whiteColor
                                              : AppColors.blackColor
                                                  .withOpacity(0.8),
                                    )),
                                AppTextstyles().simpleText(
                                    text: 'Camera',
                                    fontWeight: FontWeight.bold,
                                    textSize: 14)
                              ],
                            ),
                            Column(
                              children: [
                                IconButton(
                                    onPressed: () {
                                      imagePicker(ImageSource.gallery);
                                    },
                                    icon: Icon(
                                      size: 70,
                                      Icons.image,
                                      color:
                                          themeController.selectedTheme.value ==
                                                  ThemeMode.dark
                                              ? AppColors.whiteColor
                                              : AppColors.blackColor
                                                  .withOpacity(0.8),
                                    )),
                                AppTextstyles().simpleText(
                                    text: 'Gallery',
                                    fontWeight: FontWeight.bold,
                                    textSize: 14)
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ))
              ],
            ),
          ),
        )
        // floatingActionButton: FloatingActionButton(
        //   onPressed: () {
        //     if (controller!.value.isRecordingVideo) {
        //       stopRecording();
        //     } else {
        //       startRecording();
        //     }
        //   },
        //   child: Icon(controller!.value.isRecordingVideo ? Icons.stop : Icons.videocam),
        // ),
        );
  }
}
