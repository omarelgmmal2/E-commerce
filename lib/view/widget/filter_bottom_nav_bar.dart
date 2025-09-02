import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/design/app_button.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class FilterBottomNavBar extends StatelessWidget {
  const FilterBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104.h,
      width: 375.w,
      decoration: BoxDecoration(
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            spreadRadius: 0,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.white,
              side: BorderSide(
                color: AppColor.black,
              ),
              fixedSize: Size(160.w, 36.h),
            ),
            text: "Discard",
            textStyle: TextStyleTheme.textStyle14Medium,
            onPressed: () {},
          ),
          horizontalSpace(23),
          AppButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primary,
              fixedSize: Size(160.w, 36.h),
            ),
            text: "Apply",
            textStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
