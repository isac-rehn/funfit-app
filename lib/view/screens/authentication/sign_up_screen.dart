import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/authentication/login_screen.dart';
import 'package:funfit_app/view/screens/ready_screen.dart';
import 'package:get/get.dart';
import '../../../controllers/utils/app_extension.dart';
import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/custom-field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/social_media_icons.dart';
import '../../widgets/terms_condition.dart';

// ignore: must_be_immutable
class SignupScreen extends StatefulWidget {
  bool isAdmin;
  SignupScreen({super.key, this.isAdmin = false});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  AuthControllers authControllers = Get.put(AuthControllers());

  TextEditingController fullNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey();
  bool isLoading = false;
  bool isPasswordVisible = false;
  bool termsAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      resizeToAvoidBottomInset: true, // ensure this is enabled
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Form(
                    key: formKey,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.06.w,
                        vertical: MediaQuery.of(context).size.height * 0.01.h,
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.1.h),
                          Center(
                            child: Text('Create Your Account',
                                style: AppTextstyles.BoldBlackText()),
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          CustomField(
                            controller: fullNameController,
                            text: 'Full Name',
                            validator: (value) => value!.isEmpty
                                ? 'please enter the following field'
                                : null,
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          CustomField(
                            isPrefixIcon: true,
                            prefixIcon: const CountryCodePicker(
                              onChanged: print,
                              initialSelection: 'PK',
                              favorite: ['+92', 'PK'],
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                            ),
                            controller: phoneNumberController,
                            text: '+92 | XXX-XXXXXXX',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter the phone number';
                              }
                              if (!AppExtension.phoneExtension
                                  .hasMatch(value.trim())) {
                                return 'Please enter a valid phone number';
                              }
                              return null;
                            },
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          CustomField(
                            controller: emailController,
                            text: 'Email',
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter the email field';
                              }
                              if (!AppExtension.emailExtension
                                  .hasMatch(value.trim())) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          CustomField(
                            text: 'Password',
                            controller: passwordController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 8) {
                                return 'Password must be at least 8 characters long';
                              }
                              return null;
                            },
                            isPasswordField: true,
                            isObscured: !isPasswordVisible,
                            isSuffixIcon: true,
                            suffixIcon: IconButton(
                              icon: Icon(
                                isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  isPasswordVisible = !isPasswordVisible;
                                });
                              },
                            ),
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          TermsAndConditionsText(
                            onCheckedChanged: (value) {
                              setState(() {
                                termsAccepted = value;
                              });
                            },
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          CustomButton(
                            name: 'Signup',
                            isLoading: isLoading,
                            onTap: () async {
                              if (formKey.currentState!.validate()) {
                                if (!termsAccepted) {
                                  Get.snackbar("Terms Required",
                                      "You must accept the terms and conditions");
                                  return;
                                }
                                Get.to(ReadyScreen(
                                    fullName: fullNameController.text,
                                    phoneNumber: phoneNumberController.text,
                                    email: emailController.text,
                                    password: passwordController.text));

                                FocusScope.of(context).unfocus();
                                setState(() => isLoading = true);

                                // await authControllers.registerUser(
                                //   fullName: fullNameController.text.trim(),
                                //   email: emailController.text.trim(),
                                //   phone: phoneNumberController.text.trim(),
                                //   password: passwordController.text,
                                //   context: context,
                                // );

                                setState(() => isLoading = false);
                              }
                            },
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          Row(
                            children: [
                              const Expanded(
                                  child: Divider(
                                      color: Colors.grey, thickness: 1)),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        MediaQuery.of(context).size.width *
                                            0.01.w),
                                child: Text('Or With',
                                    style: AppTextstyles.simpleGreyText()),
                              ),
                              const Expanded(
                                  child: Divider(
                                      color: Colors.grey, thickness: 1)),
                            ],
                          ),
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          Row(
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
                          SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * 0.03.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(' Already have an account?',
                                  style: AppTextstyles.simpleGreyText()),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => const LoginScreen()));
                                },
                                child: Text('Log in',
                                    style: AppTextstyles.simpleRedText()),
                              )
                            ],
                          ),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
