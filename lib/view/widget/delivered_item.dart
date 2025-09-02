import 'package:ecommerce_flutter/core/design/app_button.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/order_details_model.dart';
import 'order_details_screen.dart';

class DeliveredItem extends StatelessWidget {
  final String typeMyOrders;
  final OrderDetailsModel model;
  const DeliveredItem({super.key, required this.typeMyOrders, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      width: 343.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(8.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 1),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(model.orderNumber, style: TextStyleTheme.textStyle16SemiBold),
              Text(
                model.dateOfBirth,
                style: TextStyleTheme.textStyle14Regular.copyWith(
                  color: AppColor.gray,
                ),
              ),
            ],
          ),
          verticalSpace(16),
          Row(
            children: [
              Text(
                "Tracking number:",
                style: TextStyleTheme.textStyle14Regular.copyWith(
                  color: AppColor.gray,
                ),
              ),
              horizontalSpace(10),
              Text(model.trackingNumber, style: TextStyleTheme.textStyle14Medium),
            ],
          ),
          verticalSpace(5),
          Row(
            children: [
              Text(
                "Quantity:",
                style: TextStyleTheme.textStyle14Regular.copyWith(
                  color: AppColor.gray,
                ),
              ),
              horizontalSpace(10),
              Text(model.quantity.toString(), style: TextStyleTheme.textStyle16SemiBold),
              Spacer(),
              Text(
                "Total Amount:",
                style: TextStyleTheme.textStyle14Regular.copyWith(
                  color: AppColor.gray,
                ),
              ),
              horizontalSpace(10),
              Text("\$${model.price}", style: TextStyleTheme.textStyle16SemiBold),
            ],
          ),
          verticalSpace(5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppButton(
                text: "Details",
                textStyle: TextStyleTheme.textStyle14Medium,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.white,
                  fixedSize: Size(98.w, 36.h),
                  side: BorderSide(color: AppColor.black),
                ),
                onPressed: () {
                  navigateTo(
                      toPage: OrderDetailsScreen(
                        typeMyOrders: typeMyOrders,
                        dateOfBirth: model.dateOfBirth,
                        orderNumber: model.orderNumber,
                        quantity: model.quantity.toString(),
                        trackingNumber: model.trackingNumber,
                      ),
                  );
                },
              ),
              Text(
                typeMyOrders,
                style: TextStyleTheme.textStyle14Medium.copyWith(
                  color: AppColor.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
