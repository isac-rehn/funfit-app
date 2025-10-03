import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';

class ViewAllWidget extends StatelessWidget {
  String text;
  void Function()? onTap;
  ViewAllWidget({super.key, this.text = '', this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppTextstyles().simpleText(text: text, textSize: 14, fontWeight: FontWeight.bold),
        GestureDetector(
            onTap: onTap,
            child: Text(
              'View all',
              style: TextStyle(color: AppColors.greyColor),
            ))
      ],
    );
  }
}
