import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/tab_controller.dart';
import 'package:funfit_app/view/screens/my_challanges_feed.dart';
import 'package:funfit_app/view/screens/public_challange_feed.dart';
import 'package:funfit_app/view/widgets/toggle_buttons.dart';
import 'package:get/get.dart';
import 'package:funfit_app/view/widgets/appbar/custom_appbar.dart';

class AddChallengesScreen extends StatelessWidget {
  const AddChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final TabControllerX controller = Get.put(TabControllerX());

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() => CustomAppBar(
                  title: controller.selectedIndex.value == 0
                      ? "Challenges"
                      : "Challenges",
                )),
            Expanded(
              child: Container(
                width: width,
                height: height * 0.9,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.08),
                    topRight: Radius.circular(width * 0.08),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: width * 0.05),
                    ToggleButton(
                        controller: controller,
                        labels: const ["Public", "My Challenges"]),
                    SizedBox(height: width * 0.05),
                    Expanded(
                      child: Obx(() => controller.selectedIndex.value == 0
                          ? const PublicChallangeFeed()
                          : const MyChallangesFeed()),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
