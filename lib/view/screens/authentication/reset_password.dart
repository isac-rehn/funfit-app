import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/view/screens/authentication/back_to_login.dart';
import 'package:get/get.dart';
import '../../../controllers/getxControllers/auth_controllers.dart';
import '../../../controllers/getxControllers/theme_controller.dart';
import '../../../controllers/utils/app_colors.dart';
import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/custom-field.dart';
import '../../widgets/custom_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String email;
  final String token;

  ResetPasswordScreen({super.key, required this.email, required this.token});

  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final AuthControllers authControllers = Get.put(AuthControllers());
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final isDark = themeController.selectedTheme.value == ThemeMode.dark;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          width: double.infinity,
          color: isDark
              ? AppColors.blackColor.withOpacity(0.8)
              : AppColors.blackColor.withOpacity(0.04),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  Center(
                    child: AppTextstyles().simpleText(
                      text: "Reset Password",
                      textSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  AppTextstyles().simpleText(
                    text: "Enter your new password below.",
                    textSize: 14,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),
                  Obx(() => CustomField(
                        text: 'Password',
                        controller: passwordController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                        isPasswordField: true,
                        isObscured: !authControllers.isPasswordVisible.value,
                        isSuffixIcon: true,
                        suffixIcon: IconButton(
                          icon: Icon(
                            authControllers.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            authControllers.togglePasswordVisibility();
                          },
                        ),
                      )),
                  SizedBox(height: 16.h),
                  Obx(() => CustomField(
                        controller: confirmPasswordController,
                        text: 'Confirm Password',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                        isPasswordField: true,
                        isObscured:
                            !authControllers.isConfirmPasswordVisible.value,
                        isSuffixIcon: true,
                        suffixIcon: IconButton(
                          icon: Icon(
                            authControllers.isConfirmPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            authControllers.toggleConfirmPasswordVisibility();
                          },
                        ),
                      )),
                  SizedBox(height: 24.h),
                  Obx(() {
                    return CustomButton(
                      name: "Reset Password",
                      width: double.infinity,
                      isLoading: authControllers.isLoadingResetPassword.value,
                      color: isDark
                          ? AppColors.blackColor
                          : Colors.black.withOpacity(0.15),
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          authControllers
                              .setNewPassword(
                            email: email,
                            token: token,
                            newPassword: passwordController.text,
                          )
                              .then((success) {
                            if (success) {
                              Get.offAll(() => BackToLogin());
                            }
                          });
                        }
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
