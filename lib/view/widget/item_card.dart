import 'package:ecommerce_flutter/models/sale_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_image.dart';
import '../../core/design/rat_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class ItemCard extends StatefulWidget {
  final SaleCardModel model;
  const ItemCard({super.key, required this.model});

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {

  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260.h,
      width: 150.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        children: [
          AppImage(
            widget.model.image,
            fit: BoxFit.contain,
          ),
          widget.model.newOrSaleLabel == null ? SizedBox.shrink() : Container(
            alignment: AlignmentDirectional.center,
            margin: EdgeInsetsGeometry.only(left: 5.w,top: 8.h),
            height: 24.h,
            width: 40.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              color: widget.model.color,
            ),
            child: Text(
              widget.model.newOrSaleLabel.toString(),
              style: TextStyleTheme.textStyle11SemiBold,
            ),
          ),
          Positioned(
            top: 160.h,
            right: 0.w,
            child: Container(
              height: 36.h,
              width: 36.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.white,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: 0,
                    color: Color(0xff000000).withOpacity(0.25),
                  )
                ],
              ),
              child: IconButton(
                onPressed: (){
                  setState(() {
                    isFav = !isFav;
                  });
                },
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? AppColor.primary : AppColor.black,
                  size: 18,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 60.h,
            left: 0.w,
            child: RatBar(),
          ),
          Positioned(
            bottom: 42.h,
            left: 0.w,
            child: Text(
              overflow: TextOverflow.ellipsis,
              widget.model.brandName,
              style: TextStyleTheme.textStyle11Regular,
            ),
          ),
          Positioned(
            bottom: 23.h,
            left: 0.w,
            child: Text(
              overflow: TextOverflow.ellipsis,
              widget.model.item,
              style: TextStyleTheme.textStyle16SemiBold,
            ),
          ),
          Positioned(
            bottom: 5.h,
            left: 0.w,
            child: Row(
              children: [
                widget.model.discountPrice == null ? SizedBox.shrink() : Text(
                  "\$${widget.model.discountPrice}",
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.gray,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                horizontalSpace(5),
                Text(
                  "\$${widget.model.price}",
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: AppColor.primary,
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
