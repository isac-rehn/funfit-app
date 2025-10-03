import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/food_logs_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:get/get.dart';

class PublicPage extends StatefulWidget {
  const PublicPage({super.key});

  @override
  State<PublicPage> createState() => _PublicPageState();
}

class _PublicPageState extends State<PublicPage> {
  final FoodLogsController foodLogsController = Get.put(FoodLogsController());

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (foodLogsController.isLoading.value) {
          return const Center(
            child: SpinKitThreeInOut(
              color: AppColors.primaryColor,
              size: 50,
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => foodLogsController.fetchPosts(loadMore: false),
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent &&
                  !foodLogsController.isLoadingMore.value &&
                  foodLogsController.allPostsCurrentPage.value <=
                      foodLogsController.allPostsLastPage.value) {
                foodLogsController.fetchPosts(loadMore: true);
              }
              return false;
            },
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              itemCount: foodLogsController.allPosts.length + 1,
              itemBuilder: (context, index) {
                if (index == foodLogsController.allPosts.length) {
                  return Obx(() => foodLogsController.isLoadingMore.value
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(
                            child: SpinKitThreeInOut(
                              color: AppColors.primaryColor,
                              size: 30,
                            ),
                          ),
                        )
                      : const SizedBox.shrink());
                }

                final post = foodLogsController.allPosts[index];
                final postId = post.postId.toString();

                return _buildPost(width, post, postId);
              },
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPost(double width, dynamic post, String postId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPostHeader(post),
        Padding(
          padding: EdgeInsets.symmetric(vertical: width * 0.02),
          child: Text(
            post.content ?? '',
            style: TextStyle(fontSize: width * 0.04, color: Colors.black),
          ),
        ),
        Padding(
            padding: EdgeInsets.only(top: width * 0.01),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      "${post.totalLikes} Likes",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "${post.totalDislikes} Dislikes",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        _showCommentSheet(post, postId);
                      },
                      child: Icon(Icons.reply,
                          size: width * 0.045, color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () {
                        _showCommentSheet(post, postId);
                      },
                      child: Text(
                        " Reply",
                        style: TextStyle(
                          color: const Color(0xFF8991A0),
                          fontSize: width * 0.035,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        foodLogsController.reactToPost(post.postId, 'like');
                      },
                      child: Icon(
                        Icons.thumb_up,
                        color: post.myReaction == 'like'
                            ? Colors.green
                            : const Color(0xFF8991A0),
                      ),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        foodLogsController.reactToPost(post.postId, 'dislike');
                      },
                      child: Icon(
                        Icons.thumb_down,
                        color: post.myReaction == 'dislike'
                            ? Colors.red
                            : const Color(0xFF8991A0),
                      ),
                    ),
                  ],
                ),
              ],
            )),
        SizedBox(height: width * 0.05),
      ],
    );
  }

  void _showCommentSheet(dynamic post, postId) {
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
                          final comments = post.comments;
                          return ListView.builder(
                            controller: scrollController,
                            itemCount: comments.isEmpty ? 1 : comments.length,
                            // Show "No Comments" if no comments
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
                                    await foodLogsController.addCommentToPost(
                                      foodLogId: post.postId,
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

  Widget _buildPostHeader(dynamic post) {
    final hasImage = post.profileImage != null && post.profileImage!.isNotEmpty;

    return Row(
      children: [
        CircleAvatar(
          backgroundImage: hasImage ? NetworkImage(post.profileImage!) : null,
          radius: 20,
          backgroundColor: Colors.grey[200],
          child: !hasImage ? Icon(Icons.person, color: Colors.grey[400]) : null,
        ),
        const SizedBox(width: 8),
        Text(
          post.username ?? 'Unknown',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            post.time ?? '',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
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
                backgroundImage: (comment.profileImage != null &&
                        comment.profileImage!.isNotEmpty)
                    ? NetworkImage(comment.profileImage!)
                    : null,
                radius: 20,
                backgroundColor: Colors.grey[200],
                child: (comment.profileImage == null ||
                        comment.profileImage!.isEmpty)
                    ? Icon(Icons.person, color: Colors.grey[400])
                    : null,
              ),
              const SizedBox(width: 8),
              Text(
                comment.username,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(width: 5),
              Text(
                comment.time,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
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
                      Text(
                        "${comment.likeCount} Likes",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${comment.dislikeCount} Dislikes",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          foodLogsController.reactToComment(
                              comment.commentId, 'like');
                        },
                        child: Icon(
                          Icons.thumb_up,
                          color: comment.myReaction == 'like'
                              ? Colors.green
                              : const Color(0xFF8991A0),
                        ),
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          foodLogsController.reactToComment(
                              comment.commentId, 'dislike');
                        },
                        child: Icon(
                          Icons.thumb_down,
                          color: comment.myReaction == 'dislike'
                              ? Colors.red
                              : const Color(0xFF8991A0),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
