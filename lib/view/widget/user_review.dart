import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/rat_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import 'custom_read_more_text.dart';

class UserReview extends StatelessWidget {
  const UserReview({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.center,
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 23.h),
          width: 311.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: AppColor.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                spreadRadius: 0,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Helene Moore", style: TextStyleTheme.textStyle14Medium),
              verticalSpace(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RatBar(),
                  Text(
                    "June 5, 2019",
                    style: TextStyleTheme.textStyle11Regular,
                  ),
                ],
              ),
              verticalSpace(11),
              CustomReadMoreText(
                text:
                    "The dress is great! Very classy and comfortable. It fit perfectly! I'm 5'7 "
                    "and 130 pounds. I am a 34B chest. This dress would be too long for those who are shorter but could be hemmed. I wouldn't recommend it for those big chested as I am smaller chested and it fit me perfectly. The underarms were not too wide and the dress was made well.",
                trimLines: 9,
              ),
              verticalSpace(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Helpful", style: TextStyleTheme.textStyle11Regular),
                  horizontalSpace(5),
                  Icon(Icons.thumb_up_alt, color: AppColor.gray),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: -15.h,
          left: 0.w,
          child: Container(
            height: 32.h,
            width: 32.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.primary,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15.r),
              child: AppImage(
                AppImages.menShirt,
                height: 32.h,
                width: 32.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
