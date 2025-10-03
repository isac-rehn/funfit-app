// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/reel_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/profile_bottom_navbar.dart';
import 'package:funfit_app/view/screens/search_reels.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:video_player/video_player.dart';

class ReelScreen extends StatefulWidget {
  final String? videoUrl; // Optional videoUrl param

  const ReelScreen({super.key, this.videoUrl});

  @override
  State<ReelScreen> createState() => _ReelScreenState();
}

class _ReelScreenState extends State<ReelScreen> {
  final ReelsController controller = Get.put(ReelsController());
  late PageController pageController;

  final _storage = GetStorage();
  RxString profileImage = ''.obs;

  @override
  void initState() {
    super.initState();

    profileImage.value = _storage.read("profile_image") ?? '';

    // Reorder reels if videoUrl passed
    if (widget.videoUrl != null && widget.videoUrl!.isNotEmpty) {
      // Wait until reels are loaded, then reorder
      controller.fetchShorts().then((_) {
        _reorderReels(widget.videoUrl!);
      });
    } else {
      // Normal init: no reorder
      controller.fetchShorts();
    }

    pageController = PageController(
      initialPage: 0, // We'll set later after reordering if needed
    );
  }

  void _reorderReels(String videoUrl) {
    final index =
        controller.shorts.indexWhere((short) => short.media == videoUrl);

    if (index != -1) {
      // Move that reel to front
      final reel = controller.shorts.removeAt(index);
      controller.shorts.insert(0, reel);

      // Jump to page 0 after reorder
      pageController.jumpToPage(0);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value && controller.shorts.isEmpty) {
            return const Center(
              child: SpinKitThreeInOut(
                color: AppColors.primaryColor,
                size: 35,
              ),
            );
          }

          return Stack(
            children: [
              RefreshIndicator(
                onRefresh: () => controller.fetchShorts(),
                child: PageView.builder(
                  controller: pageController,
                  scrollDirection: Axis.vertical,
                  itemCount: controller.shorts.length + 1,
                  onPageChanged: (index) {
                    if (index >= controller.shorts.length - 2 &&
                        !controller.isFetchingMore) {
                      controller.fetchShorts(isNextPage: true);
                    }
                  },
                  itemBuilder: (context, index) {
                    if (index == controller.shorts.length) {
                      return const Center(
                        child: SpinKitThreeInOut(
                          color: AppColors.primaryColor,
                          size: 35,
                        ),
                      );
                    }

                    final short = controller.shorts[index];
                    print("📤 Starting Fetching reels ...");
                    print('Fetcging data video file ${short.media}');
                    print(
                        'Fetcging data description file ${short.description}');
                    print('Fetcging data video file ${short.userName}');

                    return Stack(
                      children: [
                        SizedBox(
                          height: size.height,
                          width: size.width,
                          child: short.media.endsWith('.mp4')
                              ? VideoPlayerWidget(videoUrl: short.media)
                              : Image.network(
                                  short.media,
                                  fit: BoxFit.cover,
                                  width: size.width,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(
                                        child: Icon(Icons.broken_image));
                                  },
                                ),
                        ),
                        Positioned(
                          bottom: 10,
                          child: Container(
                            width: size.width,
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.04,
                              vertical: size.height * 0.01,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 20,
                                            backgroundImage:
                                                NetworkImage(short.userMedia),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            short.userName ?? "anonymous",
                                            style: const TextStyle(
                                              color: AppColors.whiteColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Obx(() {
                                        final isExpanded = controller
                                            .expandedDescriptions
                                            .contains(short.id);
                                        final isLong =
                                            short.description.length > 120;

                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              short.description,
                                              style: const TextStyle(
                                                  color: AppColors.whiteColor),
                                              maxLines: isExpanded ? null : 2,
                                              overflow: isExpanded
                                                  ? TextOverflow.visible
                                                  : TextOverflow.ellipsis,
                                            ),
                                            if (isLong)
                                              GestureDetector(
                                                onTap: () => controller
                                                    .toggleDescriptionExpanded(
                                                        short.id),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 4.0),
                                                  child: Text(
                                                    isExpanded
                                                        ? "Show less"
                                                        : "Show more",
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.15,
                                  height: size.height * 0.25,
                                  padding: EdgeInsets.only(
                                      bottom: size.height * 0.01),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              controller.toggleLike(short.id);
                                            },
                                            child: Icon(
                                              Icons.favorite,
                                              color: short.myReaction == 'like'
                                                  ? Colors.red
                                                  : AppColors.whiteColor,
                                              size: 34,
                                            ),
                                          ),
                                          Text('${short.likes}',
                                              style: const TextStyle(
                                                  color: AppColors.whiteColor)),
                                        ],
                                      ),
                                      const Column(
                                        children: [
                                          Icon(Icons.share,
                                              size: 34,
                                              color: AppColors.whiteColor),
                                          Text('Share',
                                              style: TextStyle(
                                                  color: AppColors.whiteColor)),
                                        ],
                                      ),
                                      const Column(
                                        children: [
                                          Icon(Icons.report,
                                              size: 34,
                                              color: AppColors.whiteColor),
                                          Text('Report',
                                              style: TextStyle(
                                                  color: AppColors.whiteColor)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.03,
                    vertical: size.height * 0.02,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Get.to(() => ProfileBottomNavBar()),
                        child: CircleAvatar(
                          radius: size.width * 0.05,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: profileImage.value.isNotEmpty
                              ? NetworkImage(profileImage.value)
                              : null,
                          child: profileImage.value.isEmpty
                              ? Icon(Icons.person,
                                  size: size.width * 0.05, color: Colors.grey)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Row(
                        children: [
                          Text('Successful',
                              style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(width: 10),
                          Text('Unsuccessful',
                              style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(width: 10),
                          Text('Following',
                              style: TextStyle(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.search,
                            color: AppColors.whiteColor),
                        onPressed: () {
                          Get.to(() => const SearchReels());
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  const VideoPlayerWidget({super.key, required this.videoUrl});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  bool _showPlayIcon = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl);
    _controller.initialize().then((_) {
      setState(() {
        _isInitialized = true;
        _controller.setLooping(true);
        _controller.play();
      });
    }).catchError((error) {
      print('Video init error: $error');
      setState(() {
        _hasError = true;
      });
    });
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      setState(() => _showPlayIcon = true);
    } else {
      _controller.play();
      setState(() => _showPlayIcon = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return const Center(
        child: Icon(Icons.error, color: Colors.red, size: 50),
      );
    }

    return _isInitialized
        ? GestureDetector(
            onTap: _togglePlayPause,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_controller),
                if (_showPlayIcon)
                  const Icon(Icons.play_arrow, size: 60, color: Colors.white70),
              ],
            ),
          )
        : const Center(child: CircularProgressIndicator());
  }
}
