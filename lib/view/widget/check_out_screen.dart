import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/view/widget/custom_total_price.dart';
import 'package:ecommerce_flutter/view/widget/payment_methods_screen.dart';
import 'package:ecommerce_flutter/view/widget/shipping_address_screen.dart';
import 'package:ecommerce_flutter/view/widget/success_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/delivery_method_model.dart';

class CheckOutScreen extends StatelessWidget {
  const CheckOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: true,
        automaticallyImplyLeading: true,
        title: Text("Checkout", style: TextStyleTheme.textStyle18SemiBold),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
        child: AppButton(
          text: "SUBMIT ORDER",
          textStyle: TextStyleTheme.textStyle14Medium.copyWith(
            color: AppColor.white,
          ),
          onPressed: () {
            navigateTo(toPage: SuccessScreen());
          },
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
        children: [
          Text("Shipping address", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(21),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            height: 108.h,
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
                      onPressed: () {
                        navigateTo(toPage: ShippingAddressScreen());
                      },
                      child: Text(
                        "Change",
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
              ],
            ),
          ),
          verticalSpace(56),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Payment", style: TextStyleTheme.textStyle16SemiBold),
              TextButton(
                onPressed: () {
                  navigateTo(toPage: PaymentMethodsScreen());
                },
                child: Text(
                  "Change",
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.primary,
                  ),
                ),
              ),
            ],
          ),
          verticalSpace(16),
          Row(
            children: [
              Container(
                height: 38.h,
                width: 64.w,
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
                child: AppImage(
                  AppImages.mastercard,
                  height: 25.h,
                  width: 32.w,
                  fit: BoxFit.scaleDown,
                ),
              ),
              horizontalSpace(16),
              Text(
                "**** **** **** 3947",
                style: TextStyleTheme.textStyle14Regular,
              ),
            ],
          ),
          verticalSpace(51),
          Text("Delivery method", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(21),
          SizedBox(
            height: 72.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => Container(
                height: 72.h,
                width: 100.w,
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppImage(
                      deliveryMethodList[index].icon,
                      height: 17.h,
                      width: 60.w,
                      fit: BoxFit.scaleDown,
                    ),
                    verticalSpace(5),
                    Text(
                      deliveryMethodList[index].days,
                      style: TextStyleTheme.textStyle11Regular,
                    ),
                  ],
                ),
              ),
              separatorBuilder: (context, index) => horizontalSpace(16),
              itemCount: 3,
            ),
          ),
          verticalSpace(52),
          CustomTotalPrice(desc: "Order:", price: 112),
          verticalSpace(5),
          CustomTotalPrice(desc: "Delivery:", price: 15),
          verticalSpace(5),
          CustomTotalPrice(desc: "Summary:", price: 127),
        ],
      ),
    );
  }
}
