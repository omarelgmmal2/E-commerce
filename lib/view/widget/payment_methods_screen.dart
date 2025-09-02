import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'card_row.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text(
          "Payment methods",
          style: TextStyleTheme.textStyle18SemiBold,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.black,
        onPressed: () {
          //navigateTo(toPage: AddCardScreen());
        },
        child: Icon(Icons.add,color: AppColor.white,),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Text(
              "Your payment cards",
              style: TextStyleTheme.textStyle16SemiBold,
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
              itemBuilder: (context, index) {
                return CardRow( isSelect: index == 0  , onCheckChange: () {}, onPressed: () {});
              },
              separatorBuilder: (context, index) => verticalSpace(20),
              itemCount: 2,
            ),
          ),
        ],
      ),
    );
  }
}
