import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class PriceRange extends StatefulWidget {
  const PriceRange({super.key});

  @override
  State<PriceRange> createState() => _PriceRangeState();
}

class _PriceRangeState extends State<PriceRange> {
  var priceValue = RangeValues(0, 500);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColor.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${priceValue.start.round()}",
                style: TextStyleTheme.textStyle14Medium,
              ),
              Text(
                "\$${priceValue.end.round()}",
                style: TextStyleTheme.textStyle14Medium,
              ),
            ],
          ),
          RangeSlider(
            values: priceValue,
            max: 500.0,
            min: 0.0,
            inactiveColor: AppColor.gray,
            activeColor: AppColor.primary,
            labels: RangeLabels(
              priceValue.start.round().toString(),
              priceValue.end.round().toString(),
            ),
            onChanged: (value) {
              setState(() {
                priceValue = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
