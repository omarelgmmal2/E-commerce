import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';

class FilterColors extends StatefulWidget {
  const FilterColors({super.key});

  @override
  State<FilterColors> createState() => _FilterColorsState();
}

class _FilterColorsState extends State<FilterColors> {

  final List<Color> colors = [
    Color(0xff020202),
    Color(0xffF6F6F6),
    Color(0xffB82222),
    Color(0xffBEA9A9),
    Color(0xffE2BB8D),
    Color(0xff151867),
  ];

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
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
              padding: EdgeInsets.all(3.h),
              height: 44.h,
              width: 44.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedIndex == index ? AppColor.primary : AppColor.white,
                ),
              ),
              child: CircleAvatar(
                backgroundColor: colors[index],
              ),
            ),
          ),
          separatorBuilder: (context, index) => horizontalSpace(20),
          itemCount: colors.length,
      ),
    );
  }
}
