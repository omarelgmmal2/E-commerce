import 'package:ecommerce_flutter/core/design/app_button.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_image.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/promo_codes_model.dart';

class PromoCodeItem extends StatelessWidget {
  final PromoCodesModel model;

  const PromoCodeItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 1),
            blurRadius: 25,
          ),
        ],
      ),
      child: Row(
        children: [
          model.image != null
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.only(
                        topLeft: Radius.circular(8.r),
                        bottomLeft: Radius.circular(8.r),
                      ),
                      child: AppImage(
                        model.image ?? "",
                        height: 80.h,
                        width: 80.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          model.discount.toString(),
                          style: TextStyleTheme.textStyle34Bold,
                        ),
                        horizontalSpace(2),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("%", style: TextStyleTheme.textStyle14Bold),
                            Text("off", style: TextStyleTheme.textStyle14Bold),
                          ],
                        ),
                      ],
                    ),
                  ],
                )
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 80.h,
                      width: 80.h,
                      decoration: BoxDecoration(
                        color: model.color,
                        borderRadius: BorderRadiusGeometry.only(
                          topLeft: Radius.circular(8.r),
                          bottomLeft: Radius.circular(8.r),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          model.discount.toString(),
                          style: TextStyleTheme.textStyle34Bold.copyWith(
                            color: AppColor.white,
                          ),
                        ),
                        horizontalSpace(2),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "%",
                              style: TextStyleTheme.textStyle14Bold.copyWith(
                                color: AppColor.white,
                              ),
                            ),
                            Text(
                              "off",
                              style: TextStyleTheme.textStyle14Bold.copyWith(
                                color: AppColor.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              model.offer,
                              style: TextStyleTheme.textStyle14Medium,
                            ),
                            verticalSpace(4),
                            Text(
                              model.promoCode,
                              style: TextStyleTheme.textStyle11Regular.copyWith(
                                color: AppColor.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            model.daysRemaining,
                            style: TextStyleTheme.textStyle11Regular,
                          ),
                          verticalSpace(3),
                          AppButton(
                            style: ElevatedButton.styleFrom(
                              fixedSize: Size(93.w, 36.h),
                            ),
                            text: "Apply",
                            textStyle: TextStyleTheme.textStyle14Medium
                                .copyWith(color: AppColor.white),
                            onPressed: () {},
                          ),
                        ],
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
