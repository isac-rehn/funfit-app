import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

class AppTextstyles {
  ThemeController themeController = Get.find();
  Widget simpleText({double textSize = 12, Color? color, required String text, FontWeight? fontWeight, double? height, TextAlign? textAlign}) {
    return Text(text,
        textAlign: textAlign ?? TextAlign.start,
        style: TextStyle(
            height: height,
            // fontFamily: 'medium',
            color: color ?? (themeController.selectedTheme.value == ThemeMode.light ? AppColors.blackColor : AppColors.whiteColor),
            fontSize: textSize,
            fontWeight: fontWeight ?? FontWeight.normal));
  }

  // static TextStyle simpleText() {
  //   return TextStyle(
  //     fontFamily: 'regular',
  //     color: AppColors.whiteColor,
  //     fontSize: 14,
  //   );
  // }

  static TextStyle simpleGreyText() {
    return TextStyle(
      fontFamily: 'regular',
      color: AppColors.greyColor,
      fontSize: 16,
    );
  }

  static TextStyle BoldBlackText() {
    return TextStyle(color: AppColors.blackColor, fontSize: 22, fontWeight: FontWeight.w500);
  }

  static TextStyle BoldWhiteText() {
    return TextStyle(color: AppColors.whiteColor, fontSize: 22, fontWeight: FontWeight.w500);
  }

  static TextStyle simpleRedText() {
    return TextStyle(
      fontFamily: 'medium',
      color: AppColors.buttonColor,
      fontSize: 18,
    );
  }

  static TextStyle SimpleBlackText() {
    return TextStyle(color: AppColors.greyColor, fontSize: 14, fontWeight: FontWeight.w500);
  }

  static TextStyle FullBlackBoldText() {
    return TextStyle(fontFamily: 'bold', fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.fullBlackColor);
  }

  static TextStyle NormalBlackText() {
    return TextStyle(fontFamily: 'bold', fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.fullBlackColor);
  }
}
