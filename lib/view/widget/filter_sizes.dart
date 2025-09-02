import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterSizes extends StatefulWidget {
  const FilterSizes({super.key});

  @override
  State<FilterSizes> createState() => _FilterSizesState();
}

class _FilterSizesState extends State<FilterSizes> {

  final List<String> sizes = [
    "XL",
    "XS",
    "S",
    "M",
    "L",
  ];

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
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
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              alignment: Alignment.center,
              height: 40.h,
              width: 40.h,
              decoration: BoxDecoration(
                color: selectedIndex == index ? AppColor.primary : AppColor.white,
                border: Border.all(
                  color: AppColor.gray,
                  width: 0.4,
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                sizes[index],
                style: TextStyleTheme.textStyle14Medium.copyWith(
                  color: selectedIndex == index ? AppColor.white : AppColor.black,
                ),
              ),
            ),
          ),
          separatorBuilder: (context, index) => horizontalSpace(16),
          itemCount: sizes.length,
      ),
    );
  }
}
