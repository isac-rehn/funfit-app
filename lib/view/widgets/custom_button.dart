import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import '../../controllers/utils/app_colors.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  final String name;
  Color color;
  TextStyle textStyle;
  Function()? onTap;
  final double width;
  final bool isEnabled;
  bool isLoading;
  Color borderColor;
  bool isTitleCenter;
  Color? textColor;

  CustomButton({
    super.key,
    required this.name,
    this.textColor,
    this.isLoading = false,
    this.isTitleCenter = true,
    this.color = AppColors.primaryColor,
    this.textStyle = const TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
    this.borderColor = AppColors.primaryColor,
    this.onTap,
    this.width = 300,
    this.isEnabled = false,
  });

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: mediaQuerySize.height * 0.06,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        child: isLoading
            ? const SpinKitThreeInOut(
                color: AppColors.whiteColor,
                size: 35,
              )
            : Align(
                alignment:
                    isTitleCenter ? Alignment.center : Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: mediaQuerySize.width * 0.05,
                  ),
                  child: AppTextstyles().simpleText(
                    text: name,
                    fontWeight: FontWeight.bold,
                    textSize: 14,
                    color: textColor ?? AppColors.whiteColor, // default white
                  ),
                ),
              ),
      ),
    );
  }
}
