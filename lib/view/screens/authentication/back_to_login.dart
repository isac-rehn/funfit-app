import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:get/get.dart';

import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/custom_button.dart';
import 'login_screen.dart';

class BackToLogin extends StatelessWidget {
  BackToLogin({super.key});
  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Container(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        color: themeController.selectedTheme.value == ThemeMode.light
            ? AppColors.blackColor.withOpacity(0.04)
            : AppColors.blackColor.withOpacity(0.8),
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: mediaQuerySize.height * 0.03.h,
              horizontal: mediaQuerySize.width * 0.02.w),
          child: Column(
            children: [
              Center(
                child: Container(
                  height: mediaQuerySize.height * 0.11.h,
                  width: mediaQuerySize.width * 0.3.w,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryColor,

                    shape: BoxShape.circle,
                    // color: AppColors.buttonColor,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 55,
                  ),
                ),
              ),
              Center(
                  child: AppTextstyles().simpleText(
                      text: 'Password Changed!',
                      fontWeight: FontWeight.bold,
                      textSize: 20)),
              SizedBox(
                height: mediaQuerySize.height * 0.015.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.09.w,
                    vertical: mediaQuerySize.height * 0.02.h),
                child: Center(
                  child: Text(
                      textAlign: TextAlign.center,
                      'Your password has been successfully updated. You can now log in with your new password.',
                      style: AppTextstyles.simpleGreyText()),
                ),
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.03.h,
              ),
              CustomButton(
                color: themeController.selectedTheme.value == ThemeMode.dark
                    ? AppColors.blackColor
                    : Colors.black.withOpacity(0.15),
                onTap: () {
                  Get.to(() => LoginScreen());
                },
                name: 'Back to Login',
                width: mediaQuerySize.width * 0.9.w,
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.03.h,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
