import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_image.dart';

class CustomSocialAccount extends StatelessWidget {
  final String image;
  const CustomSocialAccount({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 16.w),
      height: 64.h,
      width: 92.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
            color: Color(0xff000000).withOpacity(0.25),
          ),
        ],
      ),
      child: AppImage(image),
    );
  }
}
