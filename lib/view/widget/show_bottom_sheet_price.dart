import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/bottom_sheet_model.dart';

class ShowBottomSheetPrice extends StatefulWidget {
  const ShowBottomSheetPrice({super.key});

  @override
  State<ShowBottomSheetPrice> createState() => _ShowBottomSheetState();
}

class _ShowBottomSheetState extends State<ShowBottomSheetPrice> {

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity.w,
      padding: EdgeInsets.symmetric(vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25.r),
          topLeft: Radius.circular(25.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sort by",
                style: TextStyleTheme.textStyle18SemiBold,
              ),
            ],
          ),
          verticalSpace(30),
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    Navigator.pop(context);
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  alignment: Alignment.centerLeft,
                  height: 48.h,
                  color: selectedIndex == index ? AppColor.primary : AppColor.white,
                  child: Text(
                    bottomSheetList[index].text,
                    style: TextStyleTheme.textStyle16Regular.copyWith(
                      color: selectedIndex == index ? AppColor.white : AppColor.black
                    ),
                  ),
                ),
              ),
              separatorBuilder: (context, index) => verticalSpace(32),
              itemCount: bottomSheetList.length,
            ),
          ),
        ],
      ),
    );
  }
}
