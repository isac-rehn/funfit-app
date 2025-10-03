import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/view/screens/authentication/otp_verification_screen.dart';
import 'package:get/get.dart';

import '../../../controllers/getxControllers/theme_controller.dart';
import '../../../controllers/utils/app_colors.dart';
import '../../../controllers/utils/app_extension.dart';
import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/custom-field.dart';
import '../../widgets/custom_button.dart';
import 'login_screen.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final ThemeController themeController = Get.find();
  final AuthControllers authController = Get.find();

  @override
  Widget build(BuildContext context) {
    final mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Container(
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          color: themeController.selectedTheme.value == ThemeMode.light
              ? AppColors.blackColor.withOpacity(0.04)
              : AppColors.blackColor.withOpacity(0.8),
          padding: EdgeInsets.symmetric(
            vertical: 20.h,
            horizontal: 16.w,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 60.h),
                  Center(
                    child: AppTextstyles()
                        .simpleText(text: 'Forgot Password', textSize: 22),
                  ),
                  SizedBox(height: 16.h),
                  AppTextstyles().simpleText(
                    text: 'Enter your email to receive a password reset link.',
                    textAlign: TextAlign.center,
                    textSize: 14,
                  ),
                  SizedBox(height: 24.h),
                  CustomField(
                    controller: emailController,
                    textColor:
                        themeController.selectedTheme.value == ThemeMode.light
                            ? AppColors.blackColor
                            : AppColors.whiteColor,
                    text: 'Email',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!AppExtension.emailExtension.hasMatch(value.trim())) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24.h),
                  Obx(() {
                    return CustomButton(
                      isLoading: authController.isLoadingResetPassword.value,
                      width: double.infinity,
                      color:
                          themeController.selectedTheme.value == ThemeMode.dark
                              ? AppColors.blackColor
                              : Colors.black.withOpacity(0.15),
                      name: 'Send OTP',
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          final email = emailController.text.trim();

                          final token =
                              await authController.resetPassword(email: email);

                          if (token != null && token.isNotEmpty) {
                            Get.to(
                              () => OtpVerificationScreen(
                                email: email,
                                token: token,
                              ),
                            );
                          } else {
                            Get.snackbar("Error", "Failed to get token.");
                          }
                        }
                      },
                    );
                  }),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Remember Password?',
                          style: AppTextstyles.simpleGreyText()),
                      TextButton(
                        onPressed: () => Get.to(() => LoginScreen()),
                        child: AppTextstyles().simpleText(
                          text: 'Log in',
                          textSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
