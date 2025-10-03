import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/authentication/forgot_password.dart';
import 'package:funfit_app/view/screens/authentication/sign_up_screen.dart';
import 'package:funfit_app/view/screens/bottom_nav_bar.dart';
import 'package:funfit_app/view/screens/home_screen.dart';
import 'package:get/get.dart';

import '../../../controllers/utils/app_extension.dart';
import '../../../controllers/utils/app_textstyles.dart';

import '../../widgets/custom-field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/social_media_icons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

GlobalKey<FormState> formKey = GlobalKey();
AuthControllers authControllers = Get.put(AuthControllers());
final TextEditingController emailControler = TextEditingController();

final TextEditingController passwordController = TextEditingController();
ThemeController themeController = Get.find();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: SingleChildScrollView(
          child: SafeArea(
              child: Form(
            key: formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: mediaQuerySize.width * 0.05.w,
                  vertical: mediaQuerySize.height * 0.01.h),
              child: Column(
                children: [
                  SizedBox(
                    height: mediaQuerySize.height * 0.08.h,
                  ),
                  Center(
                      child: Text('Welcome Back',
                          style: AppTextstyles.BoldBlackText())),
                  SizedBox(
                    height: mediaQuerySize.height * 0.02.h,
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                  CustomField(
                    controller: emailControler,
                    text: 'Email',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the email field';
                      }

                      if (!AppExtension.emailExtension.hasMatch(value.trim())) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                  CustomField(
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
                      onPressed: authControllers.togglePasswordVisibility,
                    ),
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.circle_outlined,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text('Remember Password',
                              style: AppTextstyles.SimpleBlackText()),
                        ],
                      ),
                      TextButton(
                          onPressed: () {
                            Get.to(() => ForgotPasswordScreen());
                          },
                          child: Text('Forget Password?',
                              style: AppTextstyles.SimpleBlackText())),
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                  CustomButton(
                      isLoading: authControllers.isLoadingLogin.value,
                      name: 'Sign in',
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          bool result =
                              await authControllers.signInWithEmailAndPassword(
                            email: emailControler.text.trim(),
                            password: passwordController.text.trim(),
                          );

                          if (result) {
                            // Navigate to your main screen (e.g., dashboard)
                            Get.offAll(() =>
                                BottomNavigationBarScreen()); // Replace with your main screen
                          }
                        }
                      }

                      // onTap: () async {
                      //   if (formKey.currentState!.validate()) {
                      //     Get.offAll(() => BottomNavigationBarScreen());
                      //     await authControllers
                      //         .signInWithEmailAndPassword(
                      //       email: emailControler.text.trim(),
                      //       password: passwordController.text.trim(),
                      //     )
                      //         .then(
                      //       (value) {
                      //         if (value == true) {
                      //           //return Get.to(() => ImageScreen());
                      //         } else {
                      //           print('the error');
                      //         }
                      //       },
                      //     );

                      //     Get.to(() => ForgotPasswordScreen());
                      //   }
                      //   print('no');
                      // },
                      ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                  Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: mediaQuerySize.width * 0.02.w),
                        child: Text('Or With',
                            style: AppTextstyles.simpleGreyText()),
                      ),
                      const Expanded(
                        child: Divider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.02.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: mediaQuerySize.width * 0.01.w,
                        vertical: mediaQuerySize.height * 0.01.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialMediaIconsRow(
                          imgUrl: 'assets/svgs/google_icon.svg',
                          onTap: () {
                            // 👇 Call your Google signup/login logic
                            authControllers.loginWithGoogle();
                          },
                        ),
                        const SizedBox(width: 10),
                        SocialMediaIconsRow(
                          imgUrl: 'assets/svgs/facebook_icon.svg',
                          onTap: () {
                            // 👇 Call your Facebook signup/login logic
                            authControllers.loginWithFacebook();
                          },
                        ),
                        const SizedBox(width: 10),
                        SocialMediaIconsRow(
                          imgUrl: 'assets/svgs/apple_icon.svg',
                          onTap: () {
                            // 👇 Call your Apple login (if on iOS)
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.015.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('If you dont have account',
                          style: AppTextstyles.simpleGreyText()),
                      TextButton(
                          onPressed: () {
                            Get.to(() => SignupScreen());
                          },
                          child: Text(
                            'Sign Up',
                            style: AppTextstyles.simpleRedText(),
                          ))
                    ],
                  ),
                  SizedBox(
                    height: mediaQuerySize.height * 0.03.h,
                  ),
                ],
              ),
            ),
          )),
        ),
      );
    });
  }
}
