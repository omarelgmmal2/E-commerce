import 'package:ecommerce_flutter/models/sale_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/logic/helper_methods.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import '../widget/custom_filters.dart';
import '../widget/filter_screen.dart';
import '../widget/item_fav.dart';
import '../widget/show_bottom_sheet_price.dart';
import '../widget/show_bottom_sheet_sizes.dart';
import '../widget/tag_selected.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: true,
        toolbarHeight: 160.h,
        title: Text("Favorites", style: TextStyleTheme.textStyle18SemiBold),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: AppColor.black),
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
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        itemBuilder: (context, index) => ItemFav(model: saleCardList[index]),
        separatorBuilder: (context, index) => verticalSpace(20),
        itemCount: saleCardList.length,
      ),
    );
  }
}
