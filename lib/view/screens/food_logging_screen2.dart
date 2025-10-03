import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/main.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom-field.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:funfit_app/view/widgets/viewall_widget.dart';
import 'package:get/get.dart';

class FoodLoggingScreen2 extends StatelessWidget {
  String text;
  FoodLoggingScreen2({super.key, this.text = ''});
  ThemeController themeController = Get.find();

  List<String> listData = ['Breakfast', 'Lunch', 'Dinner', 'Snacks', 'Water'];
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
                    title: 'Food Logging',
                  )),
              SizedBox(
                height: mediaQuerySize.height * 0.03,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsets.only(left: mediaQuerySize.width * 0.04),
                  child: Row(
                    children: List.generate(
                      5,
                      (index) {
                        return Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: mediaQuerySize.width * 0.01),
                            padding: EdgeInsets.symmetric(
                                horizontal: mediaQuerySize.width * 0.028,
                                vertical: mediaQuerySize.width * 0.03),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: text
                                        .toLowerCase()
                                        .contains(listData[index].toLowerCase())
                                    ? AppColors.blackColor
                                    : AppColors.blackColor.withOpacity(0.4)),
                            child: Text(
                              listData[index],
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: text.toLowerCase().contains(
                                          listData[index].toLowerCase())
                                      ? AppColors.whiteColor
                                      : AppColors.whiteColor),
                            ));
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.02,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.06),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: AppTextstyles()
                        .simpleText(text: 'Previous Meal:', textSize: 14)),
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.02,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsets.only(left: mediaQuerySize.width * 0.04),
                  child: Row(
                    children: List.generate(
                      5,
                      (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: mediaQuerySize.width * 0.01),
                          padding: EdgeInsets.symmetric(
                              horizontal: mediaQuerySize.width * 0.028,
                              vertical: mediaQuerySize.width * 0.03),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: const Color(0xffCC483F)),
                          child: Text(
                            [
                              'Pizza',
                              'Burger',
                              'Apple',
                              'Orange',
                              'Pizza'
                            ][index],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: mediaQuerySize.height * 0.02,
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
                      CustomField(
                        borderColor: AppColors.greyColor,
                        color: AppColors.whiteColor,
                        prefixIcon: const Icon(Icons.search),
                        isPrefixIcon: true,
                        text: 'Search for a food...',
                      ),
                      text.toLowerCase().contains('water')
                          ? SizedBox()
                          : SizedBox(
                              height: mediaQuerySize.height * 0.015,
                            ),
                      text.toLowerCase().contains('water')
                          ? SizedBox()
                          : CustomField(
                              textColor: themeController.selectedTheme.value ==
                                      ThemeMode.dark
                                  ? AppColors.whiteColor
                                  : AppColors.blackColor,
                              text: 'Meal name',
                            ),
                      text.toLowerCase().contains('water')
                          ? SizedBox()
                          : SizedBox(
                              height: mediaQuerySize.height * 0.015,
                            ),
                      text.toLowerCase().contains('water')
                          ? SizedBox()
                          : CustomField(
                              maxLine: 1,
                              textColor: themeController.selectedTheme.value ==
                                      ThemeMode.dark
                                  ? AppColors.whiteColor
                                  : AppColors.blackColor,
                              text: 'Portion Sizes',
                              suffixIcon: const Icon(Icons.keyboard_arrow_down),
                              isSuffixIcon: true,
                            ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.025,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            vertical: mediaQuerySize.height * 0.015),
                        width: mediaQuerySize.width,
                        decoration: BoxDecoration(
                          color: themeController.selectedTheme.value ==
                                  ThemeMode.dark
                              ? AppColors.whiteColor.withOpacity(0.05)
                              : AppColors.blackColor.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.camera_alt,
                              color: themeController.selectedTheme.value ==
                                      ThemeMode.dark
                                  ? AppColors.whiteColor
                                  : AppColors.blackColor,
                            ),
                            AppTextstyles().simpleText(
                                text: 'Add photo',
                                fontWeight: FontWeight.bold,
                                textSize: 16)
                          ],
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.04,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextstyles().simpleText(
                              text: 'Share with',
                              textSize: 16,
                              fontWeight: FontWeight.bold),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.greyColor.withOpacity(0.4)),
                            child: const Icon(Icons.public),
                          )
                        ],
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.04,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: SizedBox(
                              height: mediaQuerySize.height * 0.07,
                              width: mediaQuerySize.width * 0.1,
                              child: FittedBox(
                                child: Stack(
                                  fit: StackFit.loose,
                                  children: [
                                    CircularProgressIndicator(
                                        value: 0.8,
                                        strokeWidth: 5,
                                        backgroundColor: Colors.grey[300],
                                        color: AppColors.blackColor
                                            .withOpacity(0.8)),
                                    const Positioned(
                                      top: 8,
                                      left: 9,
                                      child: Text(
                                        textAlign: TextAlign.center,
                                        '-\nCal',
                                        style: TextStyle(
                                            height: 0.8, fontSize: 10),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              AppTextstyles().simpleText(
                                  text: '0%',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                  text: '0g',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                text: 'Carbs',
                                textSize: 14,
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              AppTextstyles().simpleText(
                                  text: '0%',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                  text: '0g',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                text: 'Fat',
                                textSize: 14,
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              AppTextstyles().simpleText(
                                  text: '0%',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                  text: '0g',
                                  textSize: 14,
                                  fontWeight: FontWeight.bold),
                              AppTextstyles().simpleText(
                                text: 'Protein',
                                textSize: 14,
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      Divider(),
                      SizedBox(
                        height: mediaQuerySize.height * 0.015,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Percent of Your Daily Goals',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.greyColor),
                        ),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.02,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Calories',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.greyColor),
                              ),
                              SizedBox(
                                width: mediaQuerySize.width * 0.2,
                                child: LinearProgressIndicator(
                                  color: AppColors.blackColor,
                                  minHeight: 3,
                                  value: 0.8,
                                  backgroundColor: AppColors.greyColor,
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Carbs',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.greyColor),
                              ),
                              SizedBox(
                                width: mediaQuerySize.width * 0.2,
                                child: LinearProgressIndicator(
                                  color: AppColors.primaryColor,
                                  minHeight: 3,
                                  value: 0.34,
                                  backgroundColor: AppColors.blackColor,
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Fat',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.greyColor),
                              ),
                              SizedBox(
                                width: mediaQuerySize.width * 0.2,
                                child: LinearProgressIndicator(
                                  color: AppColors.primaryColor,
                                  minHeight: 3,
                                  value: 0.45,
                                  backgroundColor: AppColors.blackColor,
                                ),
                              )
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Protein',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.greyColor),
                              ),
                              SizedBox(
                                width: mediaQuerySize.width * 0.2,
                                child: LinearProgressIndicator(
                                  color: AppColors.greyColor,
                                  minHeight: 3,
                                  value: 0.6,
                                  backgroundColor: AppColors.blackColor,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      Row(
                        children: [
                          Text('0%'),
                          SizedBox(
                            width: mediaQuerySize.width * 0.02,
                          ),
                          Text('1,970')
                        ],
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
