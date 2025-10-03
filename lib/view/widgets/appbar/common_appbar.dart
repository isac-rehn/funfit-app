import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CommonAppBar extends StatelessWidget {
  final String title;
  final bool isProfileImage;
  final String? profileImagePath;

  const CommonAppBar({
    super.key,
    this.title = '',
    this.isProfileImage = false,
    this.profileImagePath,
  });

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    double width = mediaQuerySize.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: mediaQuerySize.height * 0.05,
          width: mediaQuerySize.width * 0.1,
          padding: EdgeInsets.all(isProfileImage ? 0 : 5),
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            shape: BoxShape.circle,
          ),
          child: isProfileImage
              ? CircleAvatar(
                  radius: width * 0.05,
                  backgroundColor: Colors.grey[200],
                  backgroundImage:
                      (profileImagePath != null && profileImagePath!.isNotEmpty)
                          ? NetworkImage(profileImagePath!)
                          : null,
                  child: (profileImagePath == null || profileImagePath!.isEmpty)
                      ? Icon(
                          Icons.person,
                          size: width * 0.05,
                          color: Colors.grey,
                        )
                      : null,
                )
              : IconButton(
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
        ),
        AppTextstyles().simpleText(
          text: title,
          textSize: 14,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: mediaQuerySize.width * 0.1),
      ],
    );
  }
}
