import 'package:ecommerce_flutter/core/design/app_button.dart';
import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/app_images.dart';
import '../../models/sale_card_model.dart';
import 'custom_order_information.dart';
import 'item_order_details.dart';

class OrderDetailsScreen extends StatelessWidget {
  final String orderNumber;
  final String trackingNumber;
  final String dateOfBirth;
  final String quantity;
  final String typeMyOrders;

  const OrderDetailsScreen({
    super.key,
    required this.orderNumber,
    required this.trackingNumber,
    required this.dateOfBirth,
    required this.quantity,
    required this.typeMyOrders,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        title: Text("Order Details", style: TextStyleTheme.textStyle18SemiBold),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: AppColor.black),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                orderNumber,
                style: TextStyleTheme.textStyle16SemiBold,
              ),
              Text(
                dateOfBirth,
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
              Text(trackingNumber, style: TextStyleTheme.textStyle14Medium),
              Spacer(),
              Text(
                typeMyOrders,
                style: TextStyleTheme.textStyle14Medium.copyWith(
                  color: AppColor.success,
                ),
              ),
            ],
          ),
          verticalSpace(16),
          Text(
            "$quantity items",
            style: TextStyleTheme.textStyle14Medium,
          ),
          verticalSpace(18),
          SizedBox(
            height: 360.h,
            child: ListView.separated(
              itemCount: saleCardList.length,
              itemBuilder: (context, index) => ItemOrderDetails(
                brandName: saleCardList[index].brandName,
                image: saleCardList[index].image,
                item: saleCardList[index].item,
                price: saleCardList[index].price,
              ),
              separatorBuilder: (context, index) => verticalSpace(24),
            ),
          ),
          verticalSpace(34),
          Text(
            "Order information",
            style: TextStyleTheme.textStyle14Medium,
          ),
          verticalSpace(16),
          SizedBox(
            width: 343.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomOrderInformation(
                  text: "Shipping Address:",
                  details: "3 Newbridge Court ,Chino Hills,CA 91709, United States",
                ),
                verticalSpace(24),
                CustomOrderInformation(
                  text: "Payment method:",
                  image: AppImages.mastercard,
                  details: "**** **** **** 3947",
                ),
                verticalSpace(24),
                CustomOrderInformation(
                  text: "Delivery method:",
                  details: "FedEx, 3 days, 15\$",
                ),
                verticalSpace(24),
                CustomOrderInformation(
                  text: "Discount:",
                  details: "10%, Personal promo code",
                ),
                verticalSpace(24),
                CustomOrderInformation(
                  text: "Total Amount:",
                  details: "\$133",
                ),
                verticalSpace(24),
              ],
            ),
          ),
          verticalSpace(34),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppButton(
                  text: "Reorder",
                  textStyle: TextStyleTheme.textStyle14Medium,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.white,
                    fixedSize: Size(160.w, 36.h),
                    side: BorderSide(
                      color: AppColor.black,
                    ),
                  ),
                  onPressed: () {},
              ),
              AppButton(
                  text: "Leave feedback",
                  textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.white,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary,
                    fixedSize: Size(160.w, 36.h),
                  ),
                  onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
