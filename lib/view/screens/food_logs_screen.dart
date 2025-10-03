import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/food_logs_controller.dart';
import 'package:funfit_app/controllers/getxControllers/tab_controller.dart';
import 'package:funfit_app/view/widgets/toggle_buttons.dart';
import 'package:get/get.dart';
import 'package:funfit_app/view/screens/public_page.dart';
import 'package:funfit_app/view/screens/my_post_page.dart';
import 'package:funfit_app/view/widgets/appbar/custom_appbar.dart';

class FoodLogScreen extends StatefulWidget {
  const FoodLogScreen({super.key});

  @override
  State<FoodLogScreen> createState() => _FoodLogScreenState();
}

class _FoodLogScreenState extends State<FoodLogScreen> {
  final TabControllerX controller = Get.put(TabControllerX());
  final FoodLogsController foodLogsController = Get.put(FoodLogsController());

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(title: "FoodLog"),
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
                      labels: const ["Public", "My Post"],
                    ),
                    SizedBox(height: width * 0.05),
                    Expanded(
                      child: Obx(() => controller.selectedIndex.value == 0
                          ? const PublicPage()
                          : const MyPostPage()),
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
