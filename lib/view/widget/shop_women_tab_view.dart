import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/models/categories_model.dart';
import 'package:ecommerce_flutter/view/widget/red_summer_sales.dart';
import 'package:ecommerce_flutter/view/widget/sub_categories_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'item_category.dart';

class ShopWomenTabView extends StatelessWidget {
  const ShopWomenTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding:  EdgeInsets.all(16.h),
        itemBuilder: (context, index) {
        var isOffer = (categoriesList[index].isOffer ?? false);
          return isOffer ? RedSummerSales(
            onTap: () {
              navigateTo(toPage: SubCategoriesScreen());
            },
            model: categoriesList[index],
          ) : ItemCategory(
            onTap: () {
              navigateTo(toPage: SubCategoriesScreen());
            },
            model: categoriesList[index],
          );
        } ,
        separatorBuilder: (context, index) => verticalSpace(16),
      itemCount: categoriesList.length,
    );
  }
}
