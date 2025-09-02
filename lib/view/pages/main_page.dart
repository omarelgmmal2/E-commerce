import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/models/sale_card_model.dart';
import 'package:ecommerce_flutter/view/widget/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widget/custom_big_banner.dart';
import '../widget/item_card.dart';
import '../widget/section_view.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomBigBanner(),
            verticalSpace(30),
            SectionView(
              text: "Sale",
              subText: "Super summer sale",
              onPressed: () {},
            ),
            verticalSpace(20),
            SizedBox(
              height: 260.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                  scrollDirection: Axis.horizontal,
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
                  separatorBuilder: (context, index) => horizontalSpace(16),
                  itemCount: saleCardList.length,
              ),
            ),
            verticalSpace(20),
            SectionView(
              text: "New",
              subText: "You’ve never seen it before!",
              onPressed: () {},
            ),
            verticalSpace(40),
            SizedBox(
              height: 260.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () {
                    navigateTo(toPage: ProductDetailsScreen(
                      model: newCardList[index],
                    ));
                  },
                  child: ItemCard(
                    model: newCardList[index],
                  ),
                ),
                separatorBuilder: (context, index) => horizontalSpace(16),
                itemCount: newCardList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
