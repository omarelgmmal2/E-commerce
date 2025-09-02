import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class CustomShippingContainer extends StatefulWidget {
  const CustomShippingContainer({super.key});

  @override
  State<CustomShippingContainer> createState() => _CustomShippingContainerState();
}

class _CustomShippingContainerState extends State<CustomShippingContainer> {

  bool isCheck = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 5.h),
      height: 140.h,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 1),
            blurRadius: 25,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Jane Doe", style: TextStyleTheme.textStyle14Medium),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Edit",
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.primary,
                  ),
                ),
              ),
            ],
          ),
          Text(
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            "3 Newbridge Court\nChino Hills, CA 91709, United States",
            style: TextStyleTheme.textStyle14Regular,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Checkbox(
                  value: isCheck,
                  activeColor: AppColor.black,
                  onChanged: (value) {
                    setState(() {
                      isCheck = !isCheck;
                    });
                  },
              ),
              Text(
                "Use as the shipping address",
                style: TextStyleTheme.textStyle14Regular,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
