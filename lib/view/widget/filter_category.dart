import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';

class FilterCategory extends StatefulWidget {
  const FilterCategory({super.key});

  @override
  State<FilterCategory> createState() => _FilterCategoryState();
}

class _FilterCategoryState extends State<FilterCategory> {

  int? selectedIndex;

  final List<String> categoryList = [
    "All",
    "Women",
    "Men",
    "Boys",
    "Girls",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 1,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
          crossAxisSpacing: 15,
          mainAxisSpacing: 20,
          childAspectRatio: 10 / 4,
        ),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              alignment: Alignment.center,
              height: 40.h,
              width: 100.w,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColor.gray,
                ),
                color: selectedIndex == index ? AppColor.primary : AppColor.white,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                categoryList[index],
                style: TextStyleTheme.textStyle14Medium.copyWith(
                  color: selectedIndex == index ? AppColor.white : AppColor.black
                ),
              ),
            ),
          ),
          itemCount: categoryList.length,
      ),
    );
  }
}
