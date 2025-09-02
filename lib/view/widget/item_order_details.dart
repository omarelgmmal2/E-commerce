import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_image.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class ItemOrderDetails extends StatelessWidget {
  final String image;
  final String item;
  final String brandName;
  final double price;

  const ItemOrderDetails({
    super.key,
    required this.image,
    required this.item,
    required this.price,
    required this.brandName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
            child: AppImage(
              image,
              height: 104.h,
              width: 104.h,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item,
                    style: TextStyleTheme.textStyle16SemiBold,
                  ),
                  verticalSpace(3),
                  Text(
                    brandName,
                    style: TextStyleTheme.textStyle11Regular,
                  ),
                  verticalSpace(3),
                  Row(
                    children: [
                      Text(
                        "Color: Black",
                        style: TextStyleTheme.textStyle11Regular.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                      horizontalSpace(20),
                      Text(
                        "Size: L",
                        style: TextStyleTheme.textStyle11Regular.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Units: 1",
                        style: TextStyleTheme.textStyle11Regular,
                      ),
                      Text(
                        "\$$price",
                        style: TextStyleTheme.textStyle14Medium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
