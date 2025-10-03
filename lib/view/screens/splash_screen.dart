import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/authentication/sign_up_screen.dart';
import 'package:funfit_app/view/screens/bottom_nav_bar.dart'; // <-- Home screen
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final GetStorage _storage = GetStorage();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      final token = _storage.read('token');
      if (token != null && token.toString().isNotEmpty) {
        // If token exists, go to Home
        Get.offAll(() => BottomNavigationBarScreen());
      } else {
        // Else go to Signup/Login screen
        Get.offAll(() => SignupScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        color: AppColors.primaryColor,
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        child: const Center(
          child: Text(
            'Funfit',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              letterSpacing: 2,
              color: AppColors.whiteColor,
            ),
          ),
        ),
      ),
    );
  }
}
