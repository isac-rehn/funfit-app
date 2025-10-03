import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/screens/authentication/forgot_password.dart';
import 'package:funfit_app/view/screens/authentication/login_screen.dart';
import 'package:funfit_app/view/screens/fitness_level_screen.dart';
import 'package:funfit_app/view/screens/help.dart';
import 'package:funfit_app/view/screens/language_screen.dart';
import 'package:funfit_app/view/screens/profile_bottom_navbar.dart';
import 'package:funfit_app/view/screens/theme_screen.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// ignore: must_be_immutable
class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  ThemeController themeController = Get.find();

  final GetStorage storage = GetStorage();

  RxString? profileImage = ''.obs;

  @override
  void initState() {
    super.initState();
    profileImage?.value = storage.read("profile_image") ?? '';
  }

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
                        isProfileImage: true,
                        title: 'Settings',
                        profileImagePath: profileImage?.value)),
                SizedBox(
                  height: mediaQuerySize.height * 0.015,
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
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25))),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        commonTile(
                          text: 'Profile Settings',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => ProfileBottomNavBar());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        commonTile(
                          text: 'Change Fitness Level',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => const FitnessLevelScreen());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        commonTile(
                          text: 'Help',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => HelpScreen());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        commonTile(
                          text: 'Language Preferences',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => LanguageScreen());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        commonTile(
                          text: 'Change Theme',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => ThemeScreen());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        commonTile(
                          text: 'Change Password',
                          mediaQuerySize: mediaQuerySize,
                          onTap: () {
                            Get.to(() => ForgotPasswordScreen());
                          },
                        ),
                        SizedBox(
                          height: mediaQuerySize.height * 0.01,
                        ),
                        GestureDetector(
                            onTap: () {
                              print('button pressed');

                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    backgroundColor: AppColors.whiteColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    content: Stack(
                                      children: [
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                AppTextstyles().simpleText(
                                                    text: 'Logout',
                                                    color: AppColors.blackColor,
                                                    fontWeight: FontWeight.bold,
                                                    textSize: 19),
                                                Container(
                                                  height:
                                                      mediaQuerySize.height *
                                                          0.04.h,
                                                  width: mediaQuerySize.width *
                                                      0.09.w,
                                                  decoration: BoxDecoration(
                                                      color: AppColors
                                                          .primaryColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10)),
                                                  child: GestureDetector(
                                                    onTap: () =>
                                                        Navigator.pop(context),
                                                    child: const Icon(
                                                      Icons.close,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                                height: mediaQuerySize.height *
                                                    0.02),
                                            AppTextstyles().simpleText(
                                                text:
                                                    'Are you sure you want to logout?',
                                                color: AppColors.blackColor
                                                    .withOpacity(0.8),
                                                textSize: 15),
                                            SizedBox(
                                              height:
                                                  mediaQuerySize.height * 0.02,
                                            ),
                                            Row(
                                              children: [
                                                CustomButton(
                                                  textColor:
                                                      AppColors.whiteColor,
                                                  width: mediaQuerySize.width *
                                                      0.3.w,
                                                  name: 'Cancel',
                                                  onTap: () {
                                                    Get.back();
                                                  },
                                                ),
                                                SizedBox(
                                                    width:
                                                        mediaQuerySize.width *
                                                            0.02),
                                                CustomButton(
                                                  textColor:
                                                      AppColors.whiteColor,
                                                  width: mediaQuerySize.width *
                                                      0.3.w,
                                                  name: 'Confirm',
                                                  onTap: () async {
                                                    await storage.erase();
                                                    Get.offAll(() =>
                                                        const LoginScreen());
                                                  },
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: mediaQuerySize.width * 0.02),
                              padding: EdgeInsets.symmetric(
                                  horizontal: mediaQuerySize.width * 0.03,
                                  vertical: mediaQuerySize.height * 0.017),
                              width: mediaQuerySize.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: themeController.selectedTheme.value ==
                                          ThemeMode.light
                                      ? AppColors.blackColor.withOpacity(0.1)
                                      : AppColors.whiteColor.withOpacity(0.1)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppTextstyles().simpleText(
                                    text: 'Logout',
                                    fontWeight: FontWeight.bold,
                                    textSize: 16,
                                  ),
                                  Icon(
                                    Icons.logout,
                                    color:
                                        themeController.selectedTheme.value ==
                                                ThemeMode.light
                                            ? AppColors.blackColor
                                            : AppColors.whiteColor,
                                  )
                                ],
                              ),
                            ))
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

  Widget commonTile(
      {required String text,
      required Size mediaQuerySize,
      void Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02),
        padding: EdgeInsets.symmetric(
            horizontal: mediaQuerySize.width * 0.03,
            vertical: mediaQuerySize.height * 0.017),
        width: mediaQuerySize.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: themeController.selectedTheme.value == ThemeMode.light
                ? AppColors.blackColor.withOpacity(0.1)
                : AppColors.whiteColor.withOpacity(0.1)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTextstyles().simpleText(
                text: text, textSize: 16, fontWeight: FontWeight.bold),
            Icon(
              Icons.edit_square,
              color: themeController.selectedTheme.value == ThemeMode.light
                  ? AppColors.blackColor
                  : AppColors.whiteColor,
            )
          ],
        ),
      ),
    );
  }
}
