import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/challanges_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/challenge_post.dart';
import 'package:funfit_app/view/screens/public_challange_feed.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MyChallangesFeed extends StatefulWidget {
  const MyChallangesFeed({super.key});

  @override
  State<MyChallangesFeed> createState() => _MyChallangesFeedState();
}

class _MyChallangesFeedState extends State<MyChallangesFeed> {
  final controller = Get.put(ChallengeController());

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.fetchMyChallanges();
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final storage = GetStorage();
    final currentUserId = storage.read('user_id');

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: SpinKitThreeInOut(
              color: AppColors.primaryColor,
              size: 35,
            ),
          );
        }

        final combinedChallenges = controller.myChallenges;

        return RefreshIndicator(
          onRefresh: () => controller.fetchMyChallanges(),
          child: NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels >=
                      scrollInfo.metrics.maxScrollExtent - 100 &&
                  !controller.isLoadingMore.value) {
                controller.loadNextPage();
              }
              return false;
            },
            child: combinedChallenges.isNotEmpty
                ? ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    itemCount: combinedChallenges.length +
                        (controller.isLoadingMore.value ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == combinedChallenges.length) {
                        return const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Center(
                            child: SpinKitThreeInOut(
                              color: AppColors.primaryColor,
                              size: 35,
                            ),
                          ),
                        );
                      }

                      final challenge = combinedChallenges[index];
                      final bool isPostedByMe =
                          challenge.userId == currentUserId;

                      return Padding(
                        padding: EdgeInsets.only(bottom: height * 0.01),
                        child: Padding(
                          padding: EdgeInsets.all(width * 0.02),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: challenge
                                            .profileImage.isNotEmpty
                                        ? NetworkImage(challenge.profileImage)
                                        : null,
                                    radius: width * 0.05,
                                    backgroundColor: Colors.grey[200],
                                    child: challenge.profileImage.isEmpty
                                        ? Icon(Icons.person,
                                            color: Colors.grey[400])
                                        : null,
                                  ),
                                  SizedBox(width: width * 0.03),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          challenge.userName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: width * 0.02),
                                        Expanded(
                                          child: Text(
                                            overflow: TextOverflow.ellipsis,
                                            " • ${challenge.createdAt.toLocal().toString().substring(0, 10)}",
                                            style: const TextStyle(
                                                color: Colors.grey),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: height * 0.01),
                              Text(
                                challenge.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: width * 0.045,
                                ),
                              ),
                              SizedBox(height: height * 0.01),
                              CategoryRow(
                                width: width,
                                category: challenge.category,
                                level: challenge.level,
                              ),
                              SizedBox(height: height * 0.01),
                              Text(
                                challenge.description,
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  color: const Color(0xFF8991A0),
                                ),
                              ),
                              SizedBox(height: height * 0.015),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text("${challenge.challengeLikes} Likes",
                                          style: TextStyle(
                                              color: const Color(0xFF8991A0),
                                              fontSize: width * 0.035,
                                              fontWeight: FontWeight.bold)),
                                      SizedBox(width: width * 0.02),
                                      Text(
                                        "${challenge.challengeDislikes} Dislikes",
                                        style: TextStyle(
                                            color: const Color(0xFF8991A0),
                                            fontSize: width * 0.035,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(width: width * 0.02),
                                      Text(
                                        isPostedByMe
                                            ? "Posted by Me"
                                            : "Accepted Challenge",
                                        style: TextStyle(
                                          color: isPostedByMe
                                              ? Colors.blue
                                              : Colors.green,
                                          fontWeight: FontWeight.bold,
                                          fontSize: width * 0.035,
                                        ),
                                      ),
                                      SizedBox(width: width * 0.02),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          controller.reactToChallenge(
                                              challenge.challengeId, 'like');
                                        },
                                        child: Icon(
                                          Icons.thumb_up_sharp,
                                          color: challenge.myReaction == 'like'
                                              ? Colors.green
                                              : const Color(0xFF8991A0),
                                          size: width * 0.05,
                                        ),
                                      ),
                                      SizedBox(width: width * 0.02),
                                      GestureDetector(
                                        onTap: () {
                                          controller.reactToChallenge(
                                              challenge.challengeId, 'dislike');
                                        },
                                        child: Icon(
                                          Icons.thumb_down_sharp,
                                          color:
                                              challenge.myReaction == 'dislike'
                                                  ? Colors.red
                                                  : const Color(0xFF8991A0),
                                          size: width * 0.05,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : const Center(
                    child: Text("No Challenges Found"),
                  ),
          ),
        );
      }),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 10.0, bottom: 16.0),
        child: GestureDetector(
          onTap: () {
            Get.to(() => ChallengePost());
          },
          child: Container(
            width: width * 0.15,
            height: width * 0.15,
            decoration: const BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }
}
