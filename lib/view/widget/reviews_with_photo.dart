import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class ReviewsWithPhoto extends StatefulWidget {
  const ReviewsWithPhoto({super.key});

  @override
  State<ReviewsWithPhoto> createState() => _ReviewsWithPhotoState();
}

class _ReviewsWithPhotoState extends State<ReviewsWithPhoto> {

  bool isShowPhoto = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "8 reviews",
          style: TextStyleTheme.textStyle24SemiBold.copyWith(
            color: AppColor.black,
          ),
        ),
        Spacer(),
        Checkbox(
          activeColor: AppColor.black,
          side: BorderSide(color: AppColor.gray,width: 2.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(4.r),
          ),
          value: isShowPhoto,
          onChanged: (value) {
            setState(() {
              isShowPhoto = !isShowPhoto;
            });
          },
        ),
        Text(
          "With photo",
          style: TextStyleTheme.textStyle14Regular.copyWith(
            color: AppColor.gray,
          ),
        ),
      ],
    );
  }
}
