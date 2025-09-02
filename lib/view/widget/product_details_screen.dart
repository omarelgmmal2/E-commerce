import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/view/widget/custom_dropdown_button_form_field.dart';
import 'package:ecommerce_flutter/view/widget/custom_read_more_text.dart';
import 'package:ecommerce_flutter/view/widget/rating_reviews.dart';
import 'package:ecommerce_flutter/view/widget/section_text_and_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/design/rat_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';
import '../../models/sale_card_model.dart';
import 'item_card.dart';

class ProductDetailsScreen extends StatefulWidget {
  final SaleCardModel model;
  const ProductDetailsScreen({super.key, required this.model});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: true,
        elevation: 0.5,
        automaticallyImplyLeading: true,
        title: Text(widget.model.item, style: TextStyleTheme.textStyle18SemiBold),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.share, color: AppColor.black),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              offset: Offset(0, -1),
              blurRadius: 1,
              color: Colors.black12,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: AppButton(
              text: "ADD TO CART",
              textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.white,
              ),
              onPressed: () {},
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 300.h,
            child: CarouselSlider.builder(
              itemCount: 5,
              itemBuilder: (context, index, realIndex) => Container(
                width: double.maxFinite.w,
                decoration: BoxDecoration(color: AppColor.white),
                child: AppImage(
                  widget.model.image,
                  height: double.maxFinite.h,
                  width: double.maxFinite.w,
                  fit: BoxFit.cover,
                ),
              ),
              options: CarouselOptions(
                height: 300.h,
                aspectRatio: 9 / 16,
                viewportFraction: 0.7,
                initialPage: 0,
                enableInfiniteScroll: false,
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                onPageChanged: (index, reason) {},
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomDropdownButtonFormField(
                      labelText: "Size",
                      onChanged: (value) {},
                      items: ["XL", "XS", "L", "S", "M"].map((filter) {
                        return DropdownMenuItem(
                          value: filter,
                          child: Text(filter),
                        );
                      }).toList(),
                    ),
                    CustomDropdownButtonFormField(
                      labelText: "Color",
                      onChanged: (value) {},
                      items: ["Black", "White", "Green", "Yellow", "Gray"].map((
                        filter,
                      ) {
                        return DropdownMenuItem(
                          value: filter,
                          child: Text(filter),
                        );
                      }).toList(),
                    ),
                    Container(
                      height: 36.h,
                      width: 36.h,
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 0,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            isFav = !isFav;
                          });
                        },
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? AppColor.primary : AppColor.gray,
                        ),
                      ),
                    ),
                  ],
                ),
                verticalSpace(22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.model.brandName,
                      style: TextStyleTheme.textStyle24SemiBold.copyWith(
                        color: AppColor.black,
                      ),
                    ),
                    Text(
                      "\$${widget.model.price}",
                      style: TextStyleTheme.textStyle24SemiBold.copyWith(
                        color: AppColor.black,
                      ),
                    ),
                  ],
                ),
                Text(
                  widget.model.item,
                  style: TextStyleTheme.textStyle11Regular,
                ),
                verticalSpace(5),
                RatBar(),
                verticalSpace(16),
                CustomReadMoreText(
                  text:
                      "Short dress in soft cotton jersey with decorative buttons down the front and a wide, frill-trimmed square neckline with concealed elastication. Elasticated seam under the bust and short puff sleeves with a small frill trim.",
                ),
                verticalSpace(16),
                Divider(color: Colors.black12, height: 0.5),
                SectionTextAndIcon(text: "Item details", onPressed: () {}),
                Divider(color: Colors.black12, height: 0.5),
                SectionTextAndIcon(text: "Shipping info", onPressed: () {}),
                Divider(color: Colors.black12, height: 0.5),
                SectionTextAndIcon(text: "Support", onPressed: () {}),
                Divider(color: Colors.black12, height: 0.5),
                SectionTextAndIcon(
                  text: "Rating & Reviews",
                  onPressed: () {
                    navigateTo(toPage: RatingReviews());
                  },
                ),
                Divider(color: Colors.black12, height: 0.5),
                verticalSpace(24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "You can also like this",
                      style: TextStyleTheme.textStyle18SemiBold,
                    ),
                    Text("12 items", style: TextStyleTheme.textStyle11Regular),
                  ],
                ),
                verticalSpace(12),
                SizedBox(
                  height: 260.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) =>
                        ItemCard(model: saleCardList[index]),
                    separatorBuilder: (context, index) => horizontalSpace(11),
                    itemCount: newCardList.length,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
