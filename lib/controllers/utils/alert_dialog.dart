import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/challenges_controllers.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:get/get.dart';

class CommonAlertDialog {
  ChallengesControllers challengesController = Get.put(ChallengesControllers());
  List challengesList = ['Yoga', 'Pilates', 'Weightlifting', 'Calisthenics', 'Stretching & Mobility'];
  showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        Size mediaQuerySize = MediaQuery.of(context).size;
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: EdgeInsets.zero,
          content: Container(
            height: mediaQuerySize.height * 0.45,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => GestureDetector(
                      onTap: () {
                        challengesController.currentChallenges.value = challengesList[index];
                        print(challengesController.currentChallenges.value);
                        Navigator.pop(context);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.005),
                        padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.015),
                        width: mediaQuerySize.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: AppColors.primaryColor,
                        ),
                        child: Center(
                          child: Text(
                            challengesList[index],
                            style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.whiteColor),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
