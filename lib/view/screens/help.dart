import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/widgets/appbar/common_appbar.dart';
import 'package:funfit_app/view/widgets/custom-field.dart';
import 'package:get/get.dart';

class HelpScreen extends StatelessWidget {
  HelpScreen({super.key});
  final ThemeController themeController = Get.find();
  final List<Map<String, String>> faqs = [
    {
      "question": "How do I manage my notifications?",
      "answer":
          "To manage notifications, go to 'Settings,' select 'Notification Settings,' and customize your preferences."
    },
    {"question": "How do I start a guided of my yoga session?", "answer": ""},
    {"question": "How do I join a support group?", "answer": ""},
    {"question": "How do I manage my Fitness?", "answer": ""},
  ];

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
                    isProfileImage: false,
                    title: 'Help',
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
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      CustomField(
                        color: AppColors.blackColor.withOpacity(0.03),
                        isPrefixIcon: true,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.greyColor,
                        ),
                        text: 'search for help',
                        textColor: AppColors.greyColor,
                        isSuffixIcon: true,
                        suffixIcon: const Icon(Icons.tune),
                      ),
                      SizedBox(
                        height: mediaQuerySize.height * 0.01,
                      ),
                      Column(
                        children: faqs.map((faq) {
                          return Card(
                            color: themeController.selectedTheme.value ==
                                    ThemeMode.dark
                                ? AppColors.whiteColor.withOpacity(0.03)
                                : AppColors.blackColor.withOpacity(0.03),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 0,
                            child: ExpansionTile(
                              title: Text(
                                faq["question"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              children: faq["answer"]!.isNotEmpty
                                  ? [
                                      Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: AppTextstyles().simpleText(
                                              text: faq["answer"]!,
                                              textSize: 14))
                                    ]
                                  : [],
                            ),
                          );
                        }).toList(),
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
