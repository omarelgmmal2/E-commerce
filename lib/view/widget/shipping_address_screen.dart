import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/text_style_theme.dart';
import 'add_shipping_address_screen.dart';
import 'custom_shipping_container.dart';

class ShippingAddressScreen extends StatelessWidget {
  const ShippingAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text(
          "Shipping Addresses",
          style: TextStyleTheme.textStyle18SemiBold,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30.r),
        ),
        onPressed: (){
          navigateTo(toPage: AddShippingAddressScreen());
        },
          child: Icon(Icons.add,color: AppColor.white,),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        itemBuilder: (context, index) => CustomShippingContainer(),
        separatorBuilder: (context, index) => verticalSpace(16),
        itemCount: 3,
      ),
    );
  }
}