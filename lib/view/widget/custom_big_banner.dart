import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/design/app_image.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/app_images.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class CustomBigBanner extends StatelessWidget {
  const CustomBigBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        AppImage(
          AppImages.bigBanner,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 35.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Fashion\nsale",
                style: TextStyleTheme.textStyle48ExtraBold.copyWith(
                  height: 0.h,
                ),
              ),
              verticalSpace(18),
              AppButton(
                text: "Check",
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(160.w, 36.h),
                  backgroundColor: AppColor.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                ),
                textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                  color: AppColor.white,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}
