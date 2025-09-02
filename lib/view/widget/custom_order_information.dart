import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class CustomOrderInformation extends StatelessWidget {
  final String text;
  final String details;
  final String? image;

  const CustomOrderInformation({
    super.key,
    required this.text,
    required this.details,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyleTheme.textStyle14Regular.copyWith(
            color: AppColor.gray,
          ),
        ),
        horizontalSpace(10),
        image == null ? SizedBox.shrink() : Padding(
          padding: EdgeInsets.only(right: 10.w),
          child: AppImage(
            image!,
            height: 25.h,
            width: 32.w,
            fit: BoxFit.cover,
          ),
        ),
        Expanded(
          child: Text(
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            details,
            style: TextStyleTheme.textStyle14Medium,
          ),
        ),
      ],
    );
  }
}
