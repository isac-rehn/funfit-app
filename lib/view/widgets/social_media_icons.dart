import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialMediaIconsRow extends StatelessWidget {
  final String imgUrl;
  final VoidCallback onTap;

  const SocialMediaIconsRow({
    required this.imgUrl,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: mediaQuerySize.height * 0.07.h,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.black.withOpacity(0.07),
        ),
        child: SvgPicture.asset(
          imgUrl,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
