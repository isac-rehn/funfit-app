// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/add_challenges_screen.dart';
import 'package:funfit_app/view/screens/food_logs_screen.dart';
import 'package:funfit_app/view/screens/guide_screen.dart';
import 'package:funfit_app/view/screens/home_screen.dart';
import 'package:funfit_app/view/screens/leader_board_screen.dart';
import 'package:funfit_app/view/screens/reel_bottom_nav_bar.dart';
import 'package:funfit_app/view/screens/settings_screen.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class BottomNavigationBarScreen extends StatefulWidget {
  int index;
  BottomNavigationBarScreen({super.key, this.index = 0});

  @override
  State<BottomNavigationBarScreen> createState() =>
      _BottomNavigationBarScreenState();
}

class _BottomNavigationBarScreenState extends State<BottomNavigationBarScreen> {
  int selectedIndex = 0;
  ThemeController themeController = Get.find();

  final List<Widget> screens = [
    const HomeScreen(),
    const FoodLogScreen(),
    const AddChallengesScreen(),
    const LeaderBoardScreen(),
    const GuideScreen(),
    const SettingScreen()
  ];

  @override
  void initState() {
    selectedIndex = widget.index;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: screens[selectedIndex.clamp(0, screens.length - 1)],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: themeController.selectedTheme.value == ThemeMode.light
              ? AppColors.whiteColor
              : AppColors.blackColor.withOpacity(0.8),
          border: Border(
            top: BorderSide(
              color: themeController.selectedTheme.value == ThemeMode.light
                  ? AppColors.whiteColor
                  : AppColors.blackColor.withOpacity(0.8),
              width: 0,
            ),
          ),
        ),
        child: Container(
          padding:
              EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02),
          width: mediaQuerySize.width,
          height: mediaQuerySize.height * 0.12,
          color: themeController.selectedTheme.value == ThemeMode.light
              ? AppColors.whiteColor
              : AppColors.blackColor.withOpacity(0.8),
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildNavItem(Icons.home, "Home", 0),
                  buildSvgNavItem('assets/svgs/apple.svg', "Food Log", 1),
                  buildNavItem(Icons.fitness_center, "Challenges", 2),
                  SizedBox(width: mediaQuerySize.width * 0.02),
                  buildNavItem(Icons.bar_chart, "Leaderboard", 3),
                  buildNavItem(Icons.book, "Guides", 4),
                  buildNavItem(Icons.settings, "Settings", 5),
                ],
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 26),
                  child: GestureDetector(
                    onTap: () {
                      // Get.to(() => SearchReelBottomNavBar());
                      Get.to(() => ReelBottomNavBar());
                    },
                    child: Container(
                      height: mediaQuerySize.height * 0.07,
                      width: mediaQuerySize.width * 0.16,
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: AssetImage('assets/images/add_button.png'),
                        ),
                        border: Border.all(
                          color: AppColors.greyColor.withOpacity(0.4),
                          width: 2,
                        ),
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNavItem(IconData icon, String label, int index) {
    final isSelected = selectedIndex == index;
    final theme = themeController.selectedTheme.value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Icon(
            icon,
            color: isSelected
                ? (theme == ThemeMode.light
                    ? AppColors.blackColor
                    : AppColors.whiteColor)
                : AppColors.greyColor,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: isSelected ? 13 : 12,
              color: isSelected
                  ? (theme == ThemeMode.light
                      ? AppColors.blackColor
                      : AppColors.whiteColor)
                  : AppColors.greyColor,
            ),
          )
        ],
      ),
    );
  }

  Widget buildSvgNavItem(String assetPath, String label, int index) {
    final isSelected = selectedIndex == index;
    final theme = themeController.selectedTheme.value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SvgPicture.asset(
            assetPath,
            color: isSelected
                ? (theme == ThemeMode.light
                    ? AppColors.blackColor
                    : AppColors.whiteColor)
                : AppColors.greyColor,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: isSelected ? 13 : 12,
              color: isSelected
                  ? (theme == ThemeMode.light
                      ? AppColors.blackColor
                      : AppColors.whiteColor)
                  : AppColors.greyColor,
            ),
          )
        ],
      ),
    );
  }
}
