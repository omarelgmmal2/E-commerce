import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/view/widget/custom_filters.dart';
import 'package:ecommerce_flutter/view/widget/filter_screen.dart';
import 'package:ecommerce_flutter/view/widget/item_card.dart';
import 'package:ecommerce_flutter/view/widget/product_details_screen.dart';
import 'package:ecommerce_flutter/view/widget/show_bottom_sheet_price.dart';
import 'package:ecommerce_flutter/view/widget/show_bottom_sheet_sizes.dart';
import 'package:ecommerce_flutter/view/widget/tag_selected.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/sale_card_model.dart';

class CategoryItemListScreen extends StatelessWidget {
  final String title;
  const CategoryItemListScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: true,
        toolbarHeight: 160.h,
        title: Text(
          title,
          style: TextStyleTheme.textStyle18SemiBold,
        ),
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.search,color: AppColor.black),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(0.h),
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                children: [
                  TagSelected(),
                  verticalSpace(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomFilters(
                        text: "Filters",
                        icon: Icons.filter_list,
                        onPressed: () {
                          navigateTo(toPage: FilterScreen());
                        },
                      ),
                      CustomFilters(
                        text: "Price: lowest to high",
                        icon: Icons.swap_vert,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) => ShowBottomSheetPrice(),
                          );
                        },
                      ),
                      CustomFilters(
                        icon: Icons.view_list_sharp,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (context) => ShowBottomSheetSizes(),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16.h),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            childAspectRatio: 1 / 1.73,
            mainAxisSpacing: 15.h,
            crossAxisSpacing: 15.w,
          ),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              navigateTo(toPage: ProductDetailsScreen(
                model: saleCardList[index],
              ));
            },
            child: ItemCard(
                model: saleCardList[index],
            ),
          ),
        itemCount: saleCardList.length,
      ),
    );
  }
}
