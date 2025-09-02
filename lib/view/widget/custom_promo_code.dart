import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/view/widget/promo_code_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_input.dart';
import '../../core/utils/app_color.dart';
import '../../models/promo_codes_model.dart';
import 'enter_promo_code.dart';

class CustomPromoCode extends StatelessWidget {
  const CustomPromoCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 25.h),
      padding: EdgeInsets.only(left: 10.w, top: 10.h),
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, offset: Offset(0, 1), blurRadius: 1),
        ],
      ),
      child: AppInput(
        labelText: "Enter your promo code",
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.done,
        suffixIcon: IconButton(
          padding: EdgeInsets.only(bottom: 0.h),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => Container(
                padding: EdgeInsets.all(16.h),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25.r),
                    topRight: Radius.circular(25.r),
                  ),
                ),
                child: ListView(
                  children: [
                    EnterPromoCode(),
                    verticalSpace(32),
                    Text(
                      "Your Promo Codes",
                      style: TextStyleTheme.textStyle18SemiBold,
                    ),
                    verticalSpace(18),
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) =>
                          PromoCodeItem(model: promoCodesList[index]),
                      separatorBuilder: (context, index) => verticalSpace(20),
                      itemCount: promoCodesList.length,
                    ),
                  ],
                ),
              ),
            );
          },
          icon: Icon(Icons.arrow_forward_outlined, color: AppColor.black),
        ),
      ),
    );
  }
}
