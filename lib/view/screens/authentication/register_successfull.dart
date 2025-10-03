import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/authentication/login_screen.dart';
import 'package:get/get.dart';

import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/custom_button.dart';

class RegisterSuccessfull extends StatelessWidget {
  RegisterSuccessfull({super.key});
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
        color: themeController.selectedTheme.value == ThemeMode.light ? AppColors.blackColor.withOpacity(0.04) : AppColors.blackColor.withOpacity(0.8),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.15.w, vertical: mediaQuerySize.height * 0.03.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: mediaQuerySize.height * 0.1.h,
              ),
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
              SizedBox(
                height: mediaQuerySize.height * 0.02,
              ),
              Center(child: AppTextstyles().simpleText(text: 'Registration Successful!', textSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(
                height: mediaQuerySize.height * 0.008.h,
              ),
              Text('Your account is awaiting admin approval. You will receive a notification once your profile is activated. ', style: AppTextstyles.simpleGreyText()),
              SizedBox(
                height: mediaQuerySize.height * 0.03.h,
              ),
              CustomButton(color: themeController.selectedTheme.value == ThemeMode.dark ? AppColors.blackColor : Colors.black.withOpacity(0.15), onTap: () => Get.offAll(() => LoginScreen()), width: mediaQuerySize.width * 0.9.w, name: 'Continue'),
            ],
          ),
        ),
      )),
    );
  }
}
