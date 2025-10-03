import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/challanges_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class PublicChallangeFeed extends StatefulWidget {
  const PublicChallangeFeed({super.key});

  @override
  State<PublicChallangeFeed> createState() => _PublicChallangeFeedState();
}

class _PublicChallangeFeedState extends State<PublicChallangeFeed> {
  final controller = Get.put(ChallengeController());
  final storage = GetStorage();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.fetchChallenges();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = storage.read('user_id');

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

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

        return RefreshIndicator(
          onRefresh: () => controller.fetchChallenges(),
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (scrollInfo.metrics.pixels >=
                      scrollInfo.metrics.maxScrollExtent - 100 &&
                  !controller.isLoadingMore.value) {
                controller.loadNextPage();
              }
              return false;
            },
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              itemCount: controller.challenges.length +
                  (controller.isLoadingMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == controller.challenges.length) {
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

                final challenge = controller.challenges[index];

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
                              backgroundImage: challenge.profileImage.isNotEmpty
                                  ? NetworkImage(challenge.profileImage)
                                  : null,
                              radius: width * 0.05,
                              backgroundColor: Colors.grey[200],
                              child: challenge.profileImage.isEmpty
                                  ? Icon(Icons.person, color: Colors.grey[400])
                                  : null,
                            ),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: Row(
                                children: [
                                  Text(
                                    challenge.userName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Expanded(
                                    child: Text(
                                      " • ${challenge.createdAt.toLocal().toString().substring(0, 10)}",
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          const TextStyle(color: Colors.grey),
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
                              fontSize: width * 0.045),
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
                              color: const Color(0xFF8991A0)),
                        ),
                        SizedBox(height: height * 0.015),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text("${challenge.challengeLikes} Likes",
                                    style: TextStyle(
                                        color: const Color(0xFF8991A0),
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: width * 0.02),
                                Text("${challenge.challengeDislikes} Dislikes",
                                    style: TextStyle(
                                        color: const Color(0xFF8991A0),
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: width * 0.02),
                                GestureDetector(
                                  onTap: () {
                                    _showCommentSheet(challenge);
                                  },
                                  child: Icon(Icons.reply,
                                      size: width * 0.045, color: Colors.grey),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    _showCommentSheet(challenge);
                                  },
                                  child: Text(" Reply",
                                      style: TextStyle(
                                          color: const Color(0xFF8991A0),
                                          fontSize: width * 0.035,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            challenge.userId != currentUserId
                                ? GestureDetector(
                                    onTap: () async {
                                      int challengeId = challenge.challengeId;

                                      await controller.acceptChallenge(
                                          currentUserId, challengeId);
                                    },
                                    child: Row(
                                      children: [
                                        Container(
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF8991A0),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsets.all(width * 0.012),
                                            child: Text(
                                              "REC",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: width * 0.022,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: width * 0.02),
                                        Text("Accept",
                                            style: TextStyle(
                                                color: const Color(0xFF8991A0),
                                                fontSize: width * 0.035,
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink(),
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
                                    color: challenge.myReaction == 'dislike'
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
            ),
          ),
        );
      }),
    );
  }

  void _showCommentSheet(dynamic challenge) {
    final TextEditingController commentController = TextEditingController();
    final RxBool isCommentLoading = false.obs;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        final double width = MediaQuery.of(context).size.width;
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.5,
          minChildSize: 0.3,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: width * 0.05,
                    right: width * 0.05,
                    top: width * 0.03,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 10,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Obx(() {
                          final comments = challenge.comments;
                          return ListView.builder(
                            controller: scrollController,
                            itemCount: comments.isEmpty ? 1 : comments.length,
                            itemBuilder: (context, commentIndex) {
                              if (comments.isEmpty) {
                                return const Center(
                                    child: Text("No comments yet"));
                              }
                              final comment = comments[commentIndex];
                              return _buildComment(width, comment);
                            },
                          );
                        }),
                      ),
                      Obx(() => isCommentLoading.value
                          ? const Padding(
                              padding: EdgeInsets.all(10),
                              child: CircularProgressIndicator(),
                            )
                          : TextField(
                              controller: commentController,
                              minLines: 1,
                              maxLines: 3,
                              textInputAction: TextInputAction.send,
                              decoration: InputDecoration(
                                hintText: "Write a comment...",
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.send,
                                      color: AppColors.primaryColor),
                                  onPressed: () async {
                                    final text = commentController.text.trim();
                                    if (text.isEmpty) {
                                      Get.snackbar(
                                          "Error", "Comment cannot be empty");
                                      return;
                                    }
                                    isCommentLoading.value = true;
                                    await controller.addCommentToChallangePost(
                                      challengeId: challenge.challengeId,
                                      description: text,
                                    );
                                    commentController.clear();
                                    isCommentLoading.value = false;
                                  },
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 15),
                              ),
                            )),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildComment(double width, dynamic comment) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.03),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: comment.profileImage?.isNotEmpty == true
                    ? NetworkImage(comment.profileImage)
                    : null,
                radius: 20,
                backgroundColor: Colors.grey[200],
                child: comment.profileImage?.isEmpty ?? true
                    ? Icon(Icons.person, color: Colors.grey[400])
                    : null,
              ),
              const SizedBox(width: 8),
              Text(comment.username,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(width: 5),
              Text(comment.time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: width * 0.01, top: width * 0.015),
            child: Text(
              comment.content,
              style: TextStyle(fontSize: width * 0.038, color: Colors.black),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: width * 0.01),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text("${comment.likeCount} Likes",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey)),
                    const SizedBox(width: 8),
                    Text("${comment.dislikeCount} Dislikes",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey)),
                  ],
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // controller.reactToComment(comment.commentId, 'like');
                      },
                      child: Icon(Icons.thumb_up,
                          color: comment.myReaction == 'like'
                              ? Colors.green
                              : const Color(0xFF8991A0)),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        // controller.reactToComment(comment.commentId, 'dislike');
                      },
                      child: Icon(Icons.thumb_down,
                          color: comment.myReaction == 'dislike'
                              ? Colors.red
                              : const Color(0xFF8991A0)),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class CategoryRow extends StatelessWidget {
  final double width;
  final String level;
  final String category;

  const CategoryRow({
    super.key,
    required this.width,
    required this.level,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildCategoryBox("Category: $category"),
        SizedBox(width: width * 0.03),
        _buildCategoryBox("Level: $level"),
      ],
    );
  }

  Widget _buildCategoryBox(String text) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3FFF4),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: width * 0.02,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: const Color(0xFF115740),
          fontSize: width * 0.035,
        ),
      ),
    );
  }
}
