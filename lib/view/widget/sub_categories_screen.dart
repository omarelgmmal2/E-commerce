import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/choose_category_model.dart';
import 'category_item_list_screen.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyleTheme.textStyle18SemiBold,
        ),
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.search,color: AppColor.black),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
            child: AppButton(
              text: "VIEW ALL ITEMS",
              textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.white,
              ),
              onPressed: (){},
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              "Choose category",
              style: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.gray,
              ),
            ),
          ),
          verticalSpace(30),
          ListView.separated(
            shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      navigateTo(toPage: CategoryItemListScreen(
                        title: chooseCategoryList[index].text,
                      ));
                    },
                    child: Container(
                      height: 20.h,
                      width: double.infinity.w,
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Text(
                        chooseCategoryList[index].text,
                        style: TextStyleTheme.textStyle16Regular,
                      ),
                    ),
                  ),
                  verticalSpace(16),
                  Divider(height: 1, color: Colors.black12),
                ],
              ),
              separatorBuilder: (context, index) => verticalSpace(16),
              itemCount: chooseCategoryList.length,
          ),
        ],
      ),
    );
  }
}
