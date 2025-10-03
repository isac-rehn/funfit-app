import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';

import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';

class ThemeScreen extends StatelessWidget {
  ThemeScreen({super.key});
  final ThemeController themeController = Get.find();
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: SafeArea(
          child: Container(
            color: themeController.selectedTheme.value == ThemeMode.light
                ? AppColors.blackColor.withOpacity(0.04)
                : AppColors.blackColor.withOpacity(0.8),
            height: mediaQuerySize.height,
            width: mediaQuerySize.width,
            child: Column(
              children: [
                SizedBox(
                  height: mediaQuerySize.height * 0.01,
                ),
                Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: mediaQuerySize.width * 0.05),
                    child: CommonAppBar(
                      isProfileImage: false,
                      title: 'Theme',
                    )),
                SizedBox(
                  height: mediaQuerySize.height * 0.03,
                ),
                Expanded(
                    child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.06,
                      vertical: mediaQuerySize.height * 0.04),
                  width: mediaQuerySize.width,
                  decoration: BoxDecoration(
                      color:
                          themeController.selectedTheme.value == ThemeMode.dark
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25))),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomButton(
                          textStyle: const TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.bold),
                          color: themeController.selectedTheme.value ==
                                  ThemeMode.dark
                              ? AppColors.whiteColor.withOpacity(0.4)
                              : AppColors.blackColor.withOpacity(0.04),
                          onTap: () {
                            themeController.darkMode();
                          },
                          name: 'Dark',
                          isTitleCenter: false,
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        CustomButton(
                          textStyle: const TextStyle(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.bold),
                          color: themeController.selectedTheme.value ==
                                  ThemeMode.dark
                              ? AppColors.whiteColor.withOpacity(0.4)
                              : AppColors.blackColor.withOpacity(0.04),
                          onTap: () {
                            themeController.lightTheme();
                          },
                          name: 'Light',
                          isTitleCenter: false,
                        ),
                      ],
                    ),
                  ),
                ))
              ],
            ),
          ),
        ),
      );
    });
  }
}
