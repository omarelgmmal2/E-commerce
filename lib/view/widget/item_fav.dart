import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/design/rat_bar.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/sale_card_model.dart';

class ItemFav extends StatelessWidget {
  final SaleCardModel model;

  const ItemFav({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 25,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8.r),
                  bottomLeft: Radius.circular(8.r),
                ),
                child: AppImage(model.image, width: 104.h, fit: BoxFit.cover),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        model.brandName,
                        style: TextStyleTheme.textStyle11Regular,
                      ),
                      verticalSpace(5),
                      Text(
                        model.item,
                        style: TextStyleTheme.textStyle16SemiBold,
                      ),
                      verticalSpace(5),
                      Row(
                        children: [
                          Text(
                            "Color: Blue",
                            style: TextStyleTheme.textStyle11Regular,
                          ),
                          horizontalSpace(25),
                          Text(
                            "Size: L",
                            style: TextStyleTheme.textStyle11Regular,
                          ),
                        ],
                      ),
                      verticalSpace(5),
                      Row(
                        children: [
                          Text(
                            "\$${model.price}",
                            style: TextStyleTheme.textStyle14Medium,
                          ),
                          horizontalSpace(25),
                          RatBar(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                padding: EdgeInsets.only(right: 12.w),
                onPressed: () {},
                icon: Icon(Icons.close, color: AppColor.gray, size: 18),
              ),
            ],
          ),
          Positioned(
            right: -5.w,
            bottom: -15.h,
            child: Container(
              height: 36.h,
              width: 36.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.primary,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 25,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () {},
                child: AppImage(AppImages.cart, height: 24.h, width: 24.h),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
