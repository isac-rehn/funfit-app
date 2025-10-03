import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../controllers/utils/app_colors.dart';

class CustomField extends StatelessWidget {
  final bool isPrefixIcon;
  final bool isSuffixIcon;
  final bool isPasswordField;
  final bool isObscured;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? color;
  final Color? textColor;

  final String? Function(String?)? validator;
  final String? text;
  final TextEditingController? controller;
  bool isReadyOnly;
  Color borderColor;
  int maxLine;

  CustomField(
      {super.key,
      this.textColor = AppColors.blackColor,
      this.borderColor = AppColors.whiteColor,
      this.maxLine = 1,
      this.text,
      this.suffixIcon,
      this.isPrefixIcon = false,
      this.isSuffixIcon = false,
      this.isPasswordField = false,
      this.isObscured = false,
      this.prefixIcon,
      this.color,
      this.validator,
      this.controller,
      this.isReadyOnly = false});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02.w),
      child: TextFormField(
        readOnly: isReadyOnly,
        maxLines: maxLine,
        controller: controller,
        obscureText: isPasswordField ? isObscured : false,
        validator: validator,
        decoration: InputDecoration(
          fillColor: color ?? Colors.black.withOpacity(0.07),
          filled: true,
          prefixIcon: isPrefixIcon ? prefixIcon : null,
          suffixIcon: isSuffixIcon ? suffixIcon : const SizedBox(),
          contentPadding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.04.w, vertical: mediaQuerySize.height * 0.025.h),
          hintText: text,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
            borderSide: BorderSide(color: borderColor, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(mediaQuerySize.width * 0.03.w), // Rounded corners
            borderSide: BorderSide(color: borderColor, width: 2), // Customize focused border
          ),
          hintStyle: TextStyle(color: textColor),
        ),
        style: TextStyle(color: textColor),
      ),
    );
  }
}
