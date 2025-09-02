import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/view/widget/create_review.dart';
import 'package:ecommerce_flutter/view/widget/custom_rating_bar_row.dart';
import 'package:ecommerce_flutter/view/widget/reviews_with_photo.dart';
import 'package:ecommerce_flutter/view/widget/user_review.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/utils/app_color.dart';

class RatingReviews extends StatelessWidget {
  const RatingReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: true,
        elevation: 0.0,
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  fixedSize: Size(140.w, 36.h),
                ),
                icon: Icon(Icons.edit, color: AppColor.white),
                text: "Write a review",
                textStyle: TextStyleTheme.textStyle11SemiBold,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    isScrollControlled: true,
                    builder: (context) => CreateReview(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          children: [
            Text("Rating&Reviews", style: TextStyleTheme.textStyle34Bold),
            verticalSpace(30),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("4.3", style: TextStyleTheme.textStyle44SemiBold),
                    Text(
                      "23 ratings",
                      style: TextStyleTheme.textStyle14Regular.copyWith(
                        color: AppColor.gray,
                      ),
                    ),
                  ],
                ),
                horizontalSpace(28),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomRatingBarRow(
                        rate: 5,
                        ratingProgress: 0.9,
                        reviewCount: 12,
                      ),
                      CustomRatingBarRow(
                        rate: 4,
                        ratingProgress: 0.4,
                        reviewCount: 5,
                      ),
                      CustomRatingBarRow(
                        rate: 3,
                        ratingProgress: 0.3,
                        reviewCount: 4,
                      ),
                      CustomRatingBarRow(
                        rate: 2,
                        ratingProgress: 0.2,
                        reviewCount: 2,
                      ),
                      CustomRatingBarRow(
                        rate: 1,
                        ratingProgress: 0.1,
                        reviewCount: 0,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            verticalSpace(33),
            ReviewsWithPhoto(),
            verticalSpace(28),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => UserReview(),
              separatorBuilder: (context, index) => verticalSpace(30),
              itemCount: 3,
            ),
          ],
        ),
      ),
    );
  }
}
