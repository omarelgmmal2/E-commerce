import 'package:ecommerce_flutter/core/design/app_button.dart';
import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AppImage(
            AppImages.success,
            height: double.infinity.h,
            width: double.infinity.w,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              verticalSpace(100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Success!", style: TextStyleTheme.textStyle34Bold),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                child: Text(
                  "Your order will be delivered soon.\nThank you for choosing our app!",
                  style: TextStyleTheme.textStyle14Medium,
                ),
              ),
              AppButton(
                text: "Continue shopping",
                textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                  color: AppColor.white,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  fixedSize: Size(175.w, 36.h),
                ),
                onPressed: () {
                  navigateTo(toPage: HomeView());
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
