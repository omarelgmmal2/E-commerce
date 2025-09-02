import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardRow extends StatelessWidget {
  final bool isSelect;
  final VoidCallback onPressed;
  final VoidCallback onCheckChange;

  const CardRow({
    super.key,
    this.isSelect = false,
    required this.onCheckChange,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            AppImage(
              AppImages.card,
              width: double.maxFinite,
              fit: BoxFit.fitWidth,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 50.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "* * * *  * * * *  * * * *  3947 ",
                    style: TextStyleTheme.textStyle24SemiBold,
                  ),
                  verticalSpace(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Card Holder Name ",
                            style: TextStyleTheme.textStyle10SemiBold,
                          ),
                          verticalSpace(8),
                          Text(
                            "Code For Any",
                            style: TextStyleTheme.textStyle14Bold.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Expiry Date ",
                            style: TextStyleTheme.textStyle10SemiBold,
                          ),
                          verticalSpace(8),
                          Text(
                            "05/28",
                            style: TextStyleTheme.textStyle14Bold.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                        ],
                      ),
                      AppImage(
                        AppImages.mastercard,
                        width: 40.w,
                        fit: BoxFit.fitWidth,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        verticalSpace(16),
        InkWell(
          onTap: onCheckChange,
          child: Row(
            children: [
              Icon(
                isSelect ? Icons.check_box : Icons.check_box_outline_blank,
                color: AppColor.black,
              ),
              horizontalSpace(16),
              Text(
                "Use as default payment method",
                style: TextStyleTheme.textStyle14Regular,
              ),
            ],
          ),
        ),
      ],
    );
  }
}