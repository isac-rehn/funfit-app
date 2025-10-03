// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/leaderboard_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../controllers/getxControllers/theme_controller.dart';

// ignore: must_be_immutable
class LeaderBoardScreen extends StatefulWidget {
  const LeaderBoardScreen({super.key});

  @override
  State<LeaderBoardScreen> createState() => _LeaderBoardScreenState();
}

class _LeaderBoardScreenState extends State<LeaderBoardScreen> {
  ThemeController themeController = Get.find();
  final LeaderBoardController leaderBoardController =
      Get.put(LeaderBoardController());
  final GetStorage storage = GetStorage();

  RxString? profileImage = ''.obs;
  String? currentUserId;

  @override
  void initState() {
    super.initState();
    profileImage?.value = storage.read("profile_image") ?? '';
    currentUserId = storage.read("user_id")?.toString();
    leaderBoardController.fetchLeaderBoardData();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Obx(() {
          if (leaderBoardController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final top1 = leaderBoardController.firstUser;
          final top2 = leaderBoardController.secondUser;
          final top3 = leaderBoardController.thirdUser;
          final others = leaderBoardController.remainingUsers;

          return Container(
            color: themeController.selectedTheme.value == ThemeMode.light
                ? AppColors.blackColor.withOpacity(0.04)
                : AppColors.blackColor.withOpacity(0.8),
            height: mediaQuerySize.height,
            width: mediaQuerySize.width,
            child: Column(
              children: [
                SizedBox(height: mediaQuerySize.height * 0.01),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.05),
                  child: CommonAppBar(
                    isProfileImage: true,
                    title: 'Leaderboard',
                    profileImagePath: profileImage?.value,
                  ),
                ),
                SizedBox(height: mediaQuerySize.height * 0.03),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.06,
                    ),
                    width: mediaQuerySize.width,
                    decoration: BoxDecoration(
                      color:
                          themeController.selectedTheme.value == ThemeMode.dark
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: mediaQuerySize.width * 0.03,
                            ),
                            child: SizedBox(
                              height: mediaQuerySize.height * 0.22,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  buildTopUserColumn(
                                      top2!, '2', mediaQuerySize),
                                  buildTopUserColumn(top1!, '1', mediaQuerySize,
                                      isFirst: true),
                                  buildTopUserColumn(
                                      top3!, '3', mediaQuerySize),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: mediaQuerySize.height * 0.015),
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: mediaQuerySize.height * 0.02),
                            decoration: BoxDecoration(
                              color: themeController.selectedTheme.value ==
                                      ThemeMode.light
                                  ? AppColors.blackColor.withOpacity(0.1)
                                  : AppColors.whiteColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: List.generate(others.length, (index) {
                                final user = others[index];
                                final rank = index + 4;
                                final isCurrentUser =
                                    user.id.toString() == currentUserId;

                                return Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: mediaQuerySize.width * 0.03),
                                  margin: EdgeInsets.symmetric(
                                      vertical: mediaQuerySize.height * 0.009,
                                      horizontal: mediaQuerySize.width * 0.03),
                                  height: mediaQuerySize.height * 0.08,
                                  width: mediaQuerySize.width,
                                  decoration: BoxDecoration(
                                    color: isCurrentUser
                                        ? AppColors.primaryColor
                                        : AppColors.whiteColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            '$rank',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: isCurrentUser
                                                  ? AppColors.whiteColor
                                                  : AppColors.blackColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            width: mediaQuerySize.width * 0.1,
                                            height:
                                                mediaQuerySize.height * 0.07,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                image: NetworkImage(user.media),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 6,
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            isCurrentUser ? 'You' : user.name,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: isCurrentUser
                                                  ? AppColors.whiteColor
                                                  : AppColors.blackColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            '${user.points} pts',
                                            style: TextStyle(
                                              fontWeight: isCurrentUser
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                              color: isCurrentUser
                                                  ? AppColors.whiteColor
                                                  : AppColors.blackColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget buildTopUserColumn(user, String rank, Size size,
      {bool isFirst = false}) {
    return Column(
      mainAxisAlignment:
          isFirst ? MainAxisAlignment.center : MainAxisAlignment.end,
      children: [
        Stack(
          children: [
            Container(
              height: isFirst ? size.height * 0.15 : size.height * 0.1,
              width: size.width * 0.25,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(user.media),
                ),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryColor, width: 4),
              ),
            ),
            Positioned(
              bottom: 3,
              left: size.width * 0.085,
              child: Container(
                height: size.height * 0.044,
                width: size.width * 0.1,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryColor,
                ),
                child: Center(
                  child: Text(
                    rank,
                    style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          width: size.width * 0.25,
          child: Text(
            user.name,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        SizedBox(
          width: size.width * 0.2,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Icon(Icons.fitness_center_outlined,
                  color: Color(0xff21D3D5)),
              Text(user.points.toString()),
            ],
          ),
        ),
      ],
    );
  }
}
