import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/design/custom_rich_text.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/view/widget/price_range.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'brand_screen.dart';
import 'filter_bottom_nav_bar.dart';
import 'filter_category.dart';
import 'filter_colors.dart';
import 'filter_sizes.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text("Filters", style: TextStyleTheme.textStyle18SemiBold),
      ),
      bottomNavigationBar: FilterBottomNavBar(),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
          Text("Price range", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(36),
          PriceRange(),
          verticalSpace(14),
          Text("Colors", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(36),
          FilterColors(),
          verticalSpace(14),
          Text("Sizes", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(36),
          FilterSizes(),
          verticalSpace(14),
          Text("Category", style: TextStyleTheme.textStyle16SemiBold),
          verticalSpace(36),
          FilterCategory(),
          verticalSpace(38),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomRichText(
                text: "Brand",
                subText: "adidas Originals, Jack & Jones, s.Oliver",
              ),
              IconButton(
                onPressed: () {
                  navigateTo(toPage: BrandScreen());
                },
                icon: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: AppColor.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
