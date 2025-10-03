import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/screens/food_logging_screen2.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:get/get.dart';

class FoodLoggingScreen1 extends StatelessWidget {
  FoodLoggingScreen1({super.key});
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
                    title: 'Add Meal',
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
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25))),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Meal Planner',
                          style: TextStyle(color: AppColors.greyColor),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.02,
                      ),
                      Column(
                        children: List.generate(
                          5,
                          (index) => GestureDetector(
                            onTap: () {
                              Get.to(() => FoodLoggingScreen2(
                                    text: [
                                      'Breakfast',
                                      'Lunch',
                                      'Dinner',
                                      'Snacks',
                                      'Water'
                                    ][index],
                                  ));
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  vertical: mediaQuerySize.height * 0.008),
                              padding: EdgeInsets.symmetric(
                                  horizontal: mediaQuerySize.width * 0.05,
                                  vertical: mediaQuerySize.height * 0.025),
                              width: mediaQuerySize.width,
                              decoration: BoxDecoration(
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.dark
                                    ? AppColors.whiteColor.withOpacity(0.1)
                                    : AppColors.bottomNavBarColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppTextstyles().simpleText(
                                      text: [
                                        'Breakfast',
                                        'Lunch',
                                        'Dinner',
                                        'Snacks',
                                        'Water'
                                      ][index],
                                      fontWeight: FontWeight.bold),
                                  Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                        color: AppColors.primaryColor,
                                        shape: BoxShape.circle),
                                    child: Icon(
                                      Icons.add,
                                      color: AppColors.whiteColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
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
