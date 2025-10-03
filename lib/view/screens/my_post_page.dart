import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/food_logs_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/widgets/build_action_button.dart';
import 'package:get/get.dart';

class MyPostPage extends StatefulWidget {
  const MyPostPage({super.key});

  @override
  State<MyPostPage> createState() => _MyPostPageState();
}

class _MyPostPageState extends State<MyPostPage> {
  final FoodLogsController foodLogsController = Get.put(FoodLogsController());

  final TextEditingController _postController = TextEditingController();

  @override
  void initState() {
    super.initState();
    foodLogsController.fetchMyPosts();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (foodLogsController.isLoading.value) {
          return const Center(
            child: SpinKitThreeInOut(color: AppColors.primaryColor, size: 50),
          );
        }

        return RefreshIndicator(
          onRefresh: () => foodLogsController.fetchMyPosts(loadMore: false),
          child: Column(
            children: [
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: (scrollInfo) {
                    if (scrollInfo.metrics.pixels ==
                            scrollInfo.metrics.maxScrollExtent &&
                        !foodLogsController.isLoadingMore.value &&
                        foodLogsController.allPostsCurrentPage.value <=
                            foodLogsController.allPostsLastPage.value) {
                      foodLogsController.fetchMyPosts(loadMore: true);
                    }
                    return false;
                  },
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    itemCount: foodLogsController.myPosts.length + 1,
                    itemBuilder: (context, index) {
                      if (index == foodLogsController.myPosts.length) {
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

                      final post = foodLogsController.myPosts[index];
                      final postId = post.postId.toString();

                      return _buildPost(width, post, postId);
                    },
                  ),
                ),
              ),

              // ⬇ Post Input Field at the Bottom
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                child: TextField(
                  controller: _postController,
                  decoration: InputDecoration(
                    hintText: 'Write something...',
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 2),
                      child: TextButton(
                        onPressed: () async {
                          if (_postController.text.trim().isNotEmpty) {
                            await foodLogsController
                                .createPost(_postController.text.trim());
                            _postController.clear();
                            foodLogsController.fetchMyPosts(loadMore: false);
                          }
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        child: const Text(
                          'Post',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPost(double width, post, postId) {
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
          padding: EdgeInsets.only(top: width * 0.015),
          child: BuildActionButton(
              width: width,
              isPublic: false,
              onLikeTap: () {
                foodLogsController.reactToPost(post.postId, 'like');
              },
              onDislikeTap: () {
                foodLogsController.reactToPost(post.postId, 'dislike');
              },
              likeCount: post.totalLikes,
              dislikeCount: post.totalDislikes,
              isLiked: post.myReaction == 'like',
              isDisliked: post.myReaction == 'dislike',
              onReplyTap: null),
        ),
        SizedBox(height: width * 0.05),
      ],
    );
  }

  Widget _buildPostHeader(post) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage:
              (post.profileImage != null && post.profileImage!.isNotEmpty)
                  ? NetworkImage(post.profileImage!)
                  : null,
          radius: 20,
          backgroundColor: Colors.grey[200],
          child: (post.profileImage == null || post.profileImage!.isEmpty)
              ? Icon(Icons.person, color: Colors.grey[400])
              : null,
        ),
        const SizedBox(width: 8),
        Text(post.username,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
        const SizedBox(width: 5),
        Expanded(
          child: Text(post.time,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ),
      ],
    );
  }
}
