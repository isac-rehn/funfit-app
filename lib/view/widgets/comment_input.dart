import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../controllers/getxControllers/tab_controller.dart';

class CommentInput extends StatelessWidget {
  final double width;
  final String postId;
  final String userName;
  final String userImage;

  const CommentInput({
    super.key,
    required this.width,
    required this.postId,
    required this.userName,
    required this.userImage,
  });

  @override
  Widget build(BuildContext context) {
    // final TabControllerX controller = Get.find();

    return Padding(
      padding: EdgeInsets.only(bottom: width * 0.02),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      // controller: controller.commentController,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: width * 0.04,
                          horizontal: width * 0.03,
                        ),
                        hintText: "What's in your mind",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04, vertical: width * 0.02),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text("Post",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
