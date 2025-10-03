import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/screens/gender_screen.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';

class ReadyScreen extends StatelessWidget {
  String fullName;
  String phoneNumber;
  String email;
  String password;

  ReadyScreen({super.key, required this.fullName, required this.phoneNumber, required this.email, required this.password});
  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Container(
          color: themeController.selectedTheme.value == ThemeMode.light ? AppColors.blackColor.withOpacity(0.04) : AppColors.blackColor.withOpacity(0.8),
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppTextstyles().simpleText(text: 'Are you ready?', fontWeight: FontWeight.bold, textSize: 24),
              SizedBox(
                height: mediaQuerySize.height * 0.024,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 100),
                child: CustomButton(
                  color: themeController.selectedTheme.value == ThemeMode.dark ? AppColors.blackColor : Colors.black.withOpacity(0.15),
                  onTap: () {
                    Get.to(() => GenderScreen(
                          email: email,
                          fullName: fullName,
                          password: password,
                          phoneNumber: phoneNumber,
                        ));
                  },
                  name: "I'm Ready",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
