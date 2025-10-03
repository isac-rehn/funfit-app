import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/bottom_nav_bar.dart';
import 'package:funfit_app/view/screens/camera_screen.dart';

import 'package:funfit_app/view/screens/search_reels.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class SearchReelBottomNavBar extends StatelessWidget {
  SearchReelBottomNavBar({super.key});
  RxInt selectedIndex = 0.obs;
  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: const Stack(
          children: [
            SearchReels(),
          ],
        ),
        bottomNavigationBar: Container(
            decoration: BoxDecoration(
                color: themeController.selectedTheme.value == ThemeMode.light
                    ? AppColors.whiteColor
                    : AppColors.blackColor.withOpacity(0.8),
                border: Border(
                    top: BorderSide(
                        color: themeController.selectedTheme.value ==
                                ThemeMode.light
                            ? AppColors.whiteColor
                            : AppColors.blackColor.withOpacity(0.8),
                        width: 0))),
            child: Container(
              padding:
                  EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02),
              width: mediaQuerySize.width,
              height: mediaQuerySize.height * 0.1,
              color: themeController.selectedTheme.value == ThemeMode.light
                  ? AppColors.whiteColor
                  : AppColors.blackColor.withOpacity(0.8),
              child: Stack(
                children: [
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 0;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.home,
                                  color: selectedIndex.value == 0
                                      ? themeController.selectedTheme.value ==
                                              ThemeMode.light
                                          ? AppColors.blackColor
                                          : AppColors.whiteColor
                                      : AppColors.greyColor),
                              Text(
                                'Home',
                                style: TextStyle(
                                    fontSize:
                                        selectedIndex.value == 0 ? 13 : 12,
                                    color: selectedIndex.value == 0
                                        ? themeController.selectedTheme.value ==
                                                ThemeMode.light
                                            ? AppColors.blackColor
                                            : AppColors.whiteColor
                                        : AppColors.greyColor),
                              )
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 1;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SvgPicture.asset(
                                'assets/svgs/apple.svg',
                                color: selectedIndex.value == 1
                                    ? themeController.selectedTheme.value ==
                                            ThemeMode.light
                                        ? AppColors.blackColor
                                        : AppColors.whiteColor
                                    : AppColors.greyColor,
                              ),
                              Text('Food Log',
                                  style: TextStyle(
                                      fontSize:
                                          selectedIndex.value == 1 ? 13 : 12,
                                      color: selectedIndex.value == 1
                                          ? themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.light
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor
                                          : AppColors.greyColor))
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 2;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.fitness_center,
                                  color: selectedIndex.value == 2
                                      ? themeController.selectedTheme.value ==
                                              ThemeMode.light
                                          ? AppColors.blackColor
                                          : AppColors.whiteColor
                                      : AppColors.greyColor),
                              Text('Challenges',
                                  style: TextStyle(
                                      fontSize:
                                          selectedIndex.value == 2 ? 13 : 12,
                                      color: selectedIndex.value == 2
                                          ? themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.light
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor
                                          : AppColors.greyColor))
                            ],
                          ),
                        ),
                        SizedBox(
                          width: mediaQuerySize.width * 0.02,
                        ),
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 3;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.bar_chart,
                                  color: selectedIndex.value == 3
                                      ? themeController.selectedTheme.value ==
                                              ThemeMode.light
                                          ? AppColors.blackColor
                                          : AppColors.whiteColor
                                      : AppColors.greyColor),
                              Text('Leaderboard',
                                  style: TextStyle(
                                      fontSize:
                                          selectedIndex.value == 3 ? 13 : 12,
                                      color: selectedIndex.value == 3
                                          ? themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.light
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor
                                          : AppColors.greyColor))
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 4;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.book,
                                  color: selectedIndex.value == 4
                                      ? themeController.selectedTheme.value ==
                                              ThemeMode.light
                                          ? AppColors.blackColor
                                          : AppColors.whiteColor
                                      : AppColors.greyColor),
                              Text('Guides',
                                  style: TextStyle(
                                      fontSize:
                                          selectedIndex.value == 4 ? 13 : 12,
                                      color: selectedIndex.value == 4
                                          ? themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.light
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor
                                          : AppColors.greyColor))
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            selectedIndex.value = 5;
                            Get.to(() => BottomNavigationBarScreen(
                                  index: selectedIndex.value,
                                ));
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.settings,
                                  color: selectedIndex.value == 5
                                      ? themeController.selectedTheme.value ==
                                              ThemeMode.light
                                          ? AppColors.blackColor
                                          : AppColors.whiteColor
                                      : AppColors.greyColor),
                              Text('Settings',
                                  style: TextStyle(
                                      fontSize:
                                          selectedIndex.value == 5 ? 13 : 12,
                                      color: selectedIndex.value == 5
                                          ? themeController
                                                      .selectedTheme.value ==
                                                  ThemeMode.light
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor
                                          : AppColors.greyColor))
                            ],
                          ),
                        )
                      ],
                    );
                  }),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => const VideoRecorder());
                        },
                        child: Container(
                          height: mediaQuerySize.height * 0.07,
                          width: mediaQuerySize.width * 0.16,
                          padding: EdgeInsets.symmetric(
                              horizontal: mediaQuerySize.width * 0.03),
                          // padding: EdgeInsets.all(0),
                          decoration: BoxDecoration(
                              image: const DecorationImage(
                                  image: AssetImage(
                                      'assets/images/add_button.png')),
                              border: Border.all(
                                  color: AppColors.greyColor.withOpacity(0.4),
                                  width: 2),
                              color: Colors.white,
                              shape: BoxShape.circle),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ))
        //  Obx(() {
        //   return BottomNavigationBar(
        //       currentIndex: selectedIndex.value,
        //       onTap: (value) {
        //         selectedIndex.value = value;
        //       },
        //       items: [
        //         BottomNavigationBarItem(
        //           icon: Icon(
        //             Icons.home,
        //             color: AppColors.blackColor,
        //           ),
        //           label: 'Home',
        //         ),
        //         BottomNavigationBarItem(icon: Icon(Icons.apple_rounded, color: AppColors.blackColor), label: 'Food Log'),
        //         BottomNavigationBarItem(icon: Icon(Icons.fitness_center, color: AppColors.blackColor), label: 'Challenges'),
        //         BottomNavigationBarItem(icon: Icon(Icons.bar_chart, color: AppColors.blackColor), label: 'Leaderboard'),
        //         BottomNavigationBarItem(icon: Icon(Icons.menu_book, color: AppColors.blackColor), label: 'Guides'),
        //         BottomNavigationBarItem(icon: Icon(Icons.settings, color: AppColors.blackColor), label: 'Settings')
        //       ]);
        // }),

        );
  }
}
