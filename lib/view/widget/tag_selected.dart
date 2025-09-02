import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/tag_selected_model.dart';

class TagSelected extends StatelessWidget {
  const TagSelected({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () {},
          child: Container(
            alignment: Alignment.center,
            height: 30.h,
            width: 100.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              color: AppColor.black,
            ),
            child: Text(
              tagSelectedList[index].text,
              style: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.white,
              ),
            ),
          ),
        ),
        separatorBuilder: (context, index) => horizontalSpace(7),
        itemCount: tagSelectedList.length,
      ),
    );
  }
}
