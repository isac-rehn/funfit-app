import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/view/screens/authentication/reset_password.dart';
import 'package:get/get.dart';
import '../../../controllers/getxControllers/otp_verification_controller.dart';
import '../../../controllers/getxControllers/theme_controller.dart';
import '../../../controllers/utils/app_colors.dart';
import '../../../controllers/utils/app_textstyles.dart';
import '../../widgets/arrow_back_button.dart';
import '../../widgets/custom_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  final String token;

  OtpVerificationScreen({super.key, required this.email, required this.token});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final VerificationController controller = Get.put(VerificationController());
  final ThemeController themeController = Get.find();
  final AuthControllers otpVerificationController = Get.put(AuthControllers());
  String otpCode = "";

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
              vertical: 24.h, horizontal: mediaQuerySize.width * 0.03),
          child: Column(
            children: [
              ArrowBackButton(backgroundColor: Colors.black.withOpacity(0.07)),
              SizedBox(height: 60.h),
              Center(
                child: AppTextstyles().simpleText(
                  text: 'Verification Code',
                  fontWeight: FontWeight.bold,
                  textSize: 20,
                ),
              ),
              SizedBox(height: 12.h),
              Text('Please enter the verification code',
                  style: AppTextstyles.simpleGreyText()),
              Text('sent to your email address.',
                  style: AppTextstyles.simpleGreyText()),
              SizedBox(height: 24.h),
              OtpTextField(
                borderRadius: BorderRadius.circular(15),
                numberOfFields: 4,
                fieldWidth: 55,
                borderColor: const Color(0xFF512DA8),
                focusedBorderColor: AppColors.buttonColor,
                cursorColor: Colors.blue,
                showFieldAsBox: true,
                margin: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.02),
                onCodeChanged: (String code) {
                  otpCode = code;
                },
                onSubmit: (String verificationCode) {
                  otpCode = verificationCode;
                },
              ),
              SizedBox(height: 40.h),
              CustomButton(
                name: 'Confirm',
                width: double.infinity,
                color: themeController.selectedTheme.value == ThemeMode.dark
                    ? AppColors.blackColor
                    : Colors.black.withOpacity(0.15),
                onTap: () async {
                  if (otpCode.length != 4) {
                    Get.snackbar("Invalid", "Please enter the 4-digit OTP");
                    return;
                  }

                  bool isValid = await otpVerificationController.verifyOtp(
                    email: widget.email,
                    otp: otpCode,
                    token: widget.token,
                  );

                  if (isValid) {
                    Get.off(() => ResetPasswordScreen(
                          email: widget.email,
                          token: widget.token,
                        ));
                  }
                },
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
