import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';

class FitnessLevelScreen extends StatefulWidget {
  const FitnessLevelScreen({super.key});

  @override
  State<FitnessLevelScreen> createState() => _FitnessLevelScreenState();
}

class _FitnessLevelScreenState extends State<FitnessLevelScreen> {
  RxInt selectedLevelIndex = 0.obs;
  ThemeController themeController = Get.find();
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Obx(() {
          return Container(
            color: themeController.selectedTheme.value == ThemeMode.light ? AppColors.blackColor.withOpacity(0.04) : AppColors.blackColor.withOpacity(0.8),
            height: mediaQuerySize.height,
            width: mediaQuerySize.width,
            child: Column(
              children: [
                SizedBox(
                  height: mediaQuerySize.height * 0.2,
                ),
                AppTextstyles().simpleText(text: "What's your fitness level?", textSize: 20, fontWeight: FontWeight.bold),
                Column(
                  children: [
                    SizedBox(
                      height: mediaQuerySize.height * 0.04,
                    ),
                    CustomButton(
                      isTitleCenter: false,
                      onTap: () {
                        selectedLevelIndex.value = 0;
                      },
                      name: 'Begginer',
                      color: themeController.selectedTheme.value == ThemeMode.dark
                          ? selectedLevelIndex.value == 0
                              ? AppColors.whiteColor.withOpacity(0.1)
                              : AppColors.bottomNavBarColor
                          : selectedLevelIndex.value == 0
                              ? AppColors.blackColor.withOpacity(0.4)
                              : AppColors.bottomNavBarColor,
                      textColor: selectedLevelIndex.value == 0 ? AppColors.whiteColor : AppColors.blackColor,
                    ),
                    SizedBox(
                      height: mediaQuerySize.height * 0.02,
                    ),
                    CustomButton(
                        isTitleCenter: false,
                        onTap: () {
                          selectedLevelIndex.value = 1;
                        },
                        name: 'Intermediate',
                        color: themeController.selectedTheme.value == ThemeMode.dark
                            ? selectedLevelIndex.value == 1
                                ? AppColors.whiteColor.withOpacity(0.1)
                                : AppColors.bottomNavBarColor
                            : selectedLevelIndex.value == 1
                                ? AppColors.blackColor.withOpacity(0.4)
                                : AppColors.bottomNavBarColor,
                        textColor: selectedLevelIndex.value == 1 ? AppColors.whiteColor : AppColors.blackColor),
                    SizedBox(
                      height: mediaQuerySize.height * 0.02,
                    ),
                    CustomButton(
                      isTitleCenter: false,
                      onTap: () {
                        selectedLevelIndex.value = 2;
                      },
                      name: 'Advanced',
                      color: themeController.selectedTheme.value == ThemeMode.dark
                          ? selectedLevelIndex.value == 2
                              ? AppColors.whiteColor.withOpacity(0.1)
                              : AppColors.bottomNavBarColor
                          : selectedLevelIndex.value == 2
                              ? AppColors.blackColor.withOpacity(0.4)
                              : AppColors.bottomNavBarColor,
                      textColor: selectedLevelIndex.value == 2 ? AppColors.whiteColor : AppColors.blackColor,
                    ),
                    SizedBox(
                      height: mediaQuerySize.height * 0.02,
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.25),
                  child: CustomButton(
                    textColor: AppColors.whiteColor,
                    color: themeController.selectedTheme.value == ThemeMode.light ? AppColors.blackColor.withOpacity(0.4) : AppColors.whiteColor.withOpacity(0.1),
                    name: 'Save',
                    onTap: () {
                      Get.back();
                    },
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
