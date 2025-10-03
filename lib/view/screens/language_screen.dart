import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:country_code_picker/country_code_picker.dart';

class LanguageScreen extends StatelessWidget {
  LanguageScreen({super.key});
  final ThemeController themeController = Get.find();

  List<String> languagesList = [
    '🇸🇦 Arabic',
    '🇧🇩 Bengali',
    '🇬🇧 English',
    '🇫🇷 French',
    '🇩🇪 German',
    '🇮🇳 Hindi',
    '🇮🇹 Italian',
    '🇯🇵 Japanese'
  ];
  RxBool isOpened = false.obs;
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Obx(() {
          return Container(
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
                      title: 'Language',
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
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        Container(
                          width: mediaQuerySize.width,
                          padding: EdgeInsets.symmetric(
                              horizontal: mediaQuerySize.width * 0.02,
                              vertical: mediaQuerySize.height * 0.025),
                          decoration: BoxDecoration(
                              color: themeController.selectedTheme.value ==
                                      ThemeMode.dark
                                  ? AppColors.whiteColor.withOpacity(0.4)
                                  : AppColors.blackColor.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppTextstyles().simpleText(
                                  text: 'Select Language',
                                  fontWeight: FontWeight.bold,
                                  textSize: 14),
                              GestureDetector(
                                onTap: () {
                                  isOpened.value = !isOpened.value;
                                },
                                child: Icon(
                                  isOpened.value
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: themeController.selectedTheme.value ==
                                          ThemeMode.dark
                                      ? AppColors.whiteColor
                                      : AppColors.blackColor,
                                ),
                              )
                            ],
                          ),
                        ),
                        isOpened.value
                            ? Card(
                                elevation: 0,
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.dark
                                    ? AppColors.whiteColor.withOpacity(0.4)
                                    : AppColors.blackColor.withOpacity(0.04),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: mediaQuerySize.width * 0.05,
                                      vertical: mediaQuerySize.height * 0.02),
                                  child: Column(
                                    children: List.generate(
                                      languagesList.length,
                                      (index) {
                                        return Row(
                                          children: [
                                            Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: AppTextstyles()
                                                    .simpleText(
                                                        text: languagesList[
                                                            index],
                                                        textSize: 16)),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              )
                            : SizedBox()
                      ],
                    ),
                  ),
                ))
              ],
            ),
          );
        }),
      ),
    );
  }
}
