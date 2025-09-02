import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_image.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class ItemBag extends StatefulWidget {
  final String image;
  final String item;
  final double price;

  const ItemBag({
    super.key,
    required this.image,
    required this.item,
    required this.price,
  });

  @override
  State<ItemBag> createState() => _ItemBagState();
}

class _ItemBagState extends State<ItemBag> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104.h,
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
            child: AppImage(
              widget.image,
              height: 104.h,
              width: 104.h,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.item,
                          style: TextStyleTheme.textStyle16SemiBold,
                        ),
                      ),
                      InkWell(onTap: () {}, child: Icon(Icons.more_vert)),
                    ],
                  ),
                  verticalSpace(2),
                  Row(
                    children: [
                      Text(
                        "Color: Black",
                        style: TextStyleTheme.textStyle11Regular.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                      horizontalSpace(20),
                      Text(
                        "Size: L",
                        style: TextStyleTheme.textStyle11Regular.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(10),
                  Row(
                    children: [
                      Container(
                        height: 36.h,
                        width: 36.h,
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              offset: Offset(0, 4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: IconButton(
                          padding: EdgeInsets.only(bottom: 10.h),
                          onPressed: () {
                            if (count > 1) {
                              setState(() {
                                count--;
                              });
                            }
                          },
                          icon: Icon(Icons.minimize, color: AppColor.gray),
                        ),
                      ),
                      horizontalSpace(12),
                      Text("$count", style: TextStyleTheme.textStyle14Medium),
                      horizontalSpace(12),
                      Container(
                        height: 36.h,
                        width: 36.h,
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              offset: Offset(0, 4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              count++;
                            });
                          },
                          icon: Icon(Icons.add, color: AppColor.gray),
                        ),
                      ),
                      Spacer(),
                      Text(
                        "\$${widget.price}",
                        style: TextStyleTheme.textStyle14Medium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
