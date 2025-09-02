import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class CustomRatingBarRow extends StatelessWidget {
  final double rate;
  final double ratingProgress;
  final int reviewCount;

  const CustomRatingBarRow({
    super.key,
    required this.rate,
    required this.ratingProgress,
    required this.reviewCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IgnorePointer(
          ignoring: true,
          child: RatingBar.builder(
            initialRating: 5.0 - rate,
            minRating: 0,
            direction: Axis.horizontal,
            allowHalfRating: true,
            ignoreGestures: true,
            itemCount: 5,
            itemSize: 18,
            unratedColor: Colors.amber,
            itemBuilder: (context, _) =>
                Icon(Icons.star, color: Colors.white),
            onRatingUpdate: (rating) {},
          ),
        ),
        horizontalSpace(5),
        Expanded(
          child: LinearProgressIndicator(
            value: ratingProgress,
            color: AppColor.primary,
            backgroundColor: AppColor.white,
            minHeight: 8.h,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        horizontalSpace(20),
        Text(
          "$reviewCount".toString(),
          style: TextStyleTheme.textStyle14Regular,
        ),
      ],
    );
  }
}
