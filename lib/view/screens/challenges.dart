import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:funfit_app/controllers/getxControllers/challenges_controllers.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/alert_dialog.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom-field.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:funfit_app/view/widgets/viewall_widget.dart';
import 'package:get/get.dart';

class ChallengeScreen extends StatelessWidget {
  ChallengeScreen({super.key});
  ChallengesControllers challengesController = Get.put(ChallengesControllers());
  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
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
                    isProfileImage: true,
                    title: 'Challenges',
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
                    color: themeController.selectedTheme.value == ThemeMode.dark
                        ? AppColors.blackColor
                        : AppColors.whiteColor,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25))),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Choose Random Challenge',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.greyColor),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: mediaQuerySize.width * 0.08),
                        child: CustomButton(
                          color: themeController.selectedTheme.value ==
                                  ThemeMode.dark
                              ? AppColors.whiteColor.withOpacity(0.1)
                              : Colors.black.withOpacity(0.15),
                          name: 'Start Random Challenge',
                          onTap: () =>
                              CommonAlertDialog().showCustomDialog(context),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      ViewAllWidget(text: 'Workout Category'),
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            5,
                            (index) {
                              return Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: mediaQuerySize.width * 0.01),
                                height: mediaQuerySize.height * 0.22,
                                width: mediaQuerySize.width * 0.37,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    image: const DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                            'assets/images/category_image.png'))),
                              );
                            },
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Current Challenges',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.greyColor),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.02,
                      ),
                      Column(
                        children: List.generate(
                          challengesController
                                  .currentChallenges.value.isNotEmpty
                              ? 1
                              : 7,
                          (index) => Obx(() {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: mediaQuerySize.height * 0.01),
                              child: Card(
                                shadowColor:
                                    themeController.selectedTheme.value ==
                                            ThemeMode.light
                                        ? AppColors.blackColor
                                        : AppColors.whiteColor,
                                elevation: 3,
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.light
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor.withOpacity(0.8),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: mediaQuerySize.width * 0.04,
                                      vertical: mediaQuerySize.height * 0.025),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            AppTextstyles().simpleText(
                                                text: 'Push up',
                                                textSize: 14,
                                                fontWeight: FontWeight.bold),
                                            SizedBox(
                                              height:
                                                  mediaQuerySize.height * 0.005,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                AppTextstyles().simpleText(
                                                  text: '100 push up a day',
                                                  textSize: 14,
                                                ),
                                                AppTextstyles().simpleText(
                                                  text: '5:00 min',
                                                  textSize: 14,
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height:
                                                  mediaQuerySize.height * 0.01,
                                            ),
                                            Stack(
                                              children: [
                                                LinearProgressIndicator(
                                                  borderRadius:
                                                      BorderRadius.circular(7),
                                                  value: 0.3,
                                                  backgroundColor:
                                                      themeController
                                                                  .selectedTheme
                                                                  .value ==
                                                              ThemeMode.light
                                                          ? AppColors.blackColor
                                                              .withOpacity(0.04)
                                                          : AppColors.blackColor
                                                              .withOpacity(0.8),
                                                  minHeight: 20,
                                                  color:
                                                      const Color(0xff21D3D5),
                                                ),
                                                Center(child: Text('80%'))
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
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
  }
}
