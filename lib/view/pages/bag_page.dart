import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/models/sale_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../widget/check_out_screen.dart';
import '../widget/custom_promo_code.dart';
import '../widget/item_bag.dart';

class BagPage extends StatelessWidget {
  const BagPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: AppColor.black),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          children: [
            Text("My Bag", style: TextStyleTheme.textStyle34Bold),
            verticalSpace(24),
            SizedBox(
              height: 380.h,
              child: ListView.separated(
                itemCount: saleCardList.length,
                itemBuilder: (context, index) => ItemBag(
                  image: saleCardList[index].image,
                  item: saleCardList[index].item,
                  price: saleCardList[index].price,
                ),
                separatorBuilder: (context, index) => verticalSpace(24),
              ),
            ),
            CustomPromoCode(),
            verticalSpace(28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total amount:",
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.gray,
                  ),
                ),
                Text("\$124", style: TextStyleTheme.textStyle18SemiBold),
              ],
            ),
            verticalSpace(24),
            AppButton(
              text: "CHECK OUT",
              textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.white,
              ),
              onPressed: () {
                navigateTo(toPage: CheckOutScreen());
              },
            ),
          ],
        ),
      ),
    );
  }
}
