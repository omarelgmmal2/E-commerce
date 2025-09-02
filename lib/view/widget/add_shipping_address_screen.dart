import 'package:ecommerce_flutter/core/design/app_input.dart';
import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/utils/app_color.dart';

class AddShippingAddressScreen extends StatelessWidget {
  const AddShippingAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text(
          "Adding Shipping Addresses",
          style: TextStyleTheme.textStyle18SemiBold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          child: Column(
            children: [
              AppInput(
                labelText: "Full Name",
                paddingBottom: 20.h,
              ),

              AppInput(
                labelText: "Address",
                paddingBottom: 20.h,
              ),

              AppInput(
                labelText: "City",
                paddingBottom: 20.h,
              ),

              AppInput(
                labelText: "State/Province/Region",
                paddingBottom: 20.h,
              ),

              AppInput(
                labelText: "Zip Code (Postal Code)",
                paddingBottom: 20.h,
              ),

              AppInput(
                labelText: "Country",
              ),
              verticalSpace(40),
              AppButton(
                text: "SAVE ADDRESS",
                textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                  color: AppColor.white,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}