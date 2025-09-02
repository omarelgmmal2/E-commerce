import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class ShowBottomSheetSizes extends StatefulWidget {
  const ShowBottomSheetSizes({super.key});

  @override
  State<ShowBottomSheetSizes> createState() => _ShowBottomSheetSizesState();
}

class _ShowBottomSheetSizesState extends State<ShowBottomSheetSizes> {
  int? selectedIndex;
  final List<String> sizes = ["XL", "XS", "S", "M", "L"];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 368.h,
      width: double.infinity.w,
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25.r),
          topLeft: Radius.circular(25.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Select size", style: TextStyleTheme.textStyle18SemiBold),
            ],
          ),
          verticalSpace(30),
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 22,
              mainAxisSpacing: 16,
              childAspectRatio: 10 / 4,
            ),
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) => GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Container(
                alignment: Alignment.center,
                height: 40.h,
                width: 100.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: selectedIndex == index
                        ? AppColor.primary
                        : AppColor.gray,
                  ),
                  color: selectedIndex == index
                      ? AppColor.primary
                      : AppColor.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  sizes[index],
                  style: TextStyleTheme.textStyle14Medium.copyWith(
                    color: selectedIndex == index
                        ? AppColor.white
                        : AppColor.black,
                  ),
                ),
              ),
            ),
            itemCount: sizes.length,
          ),
          verticalSpace(24),
          Divider(color: AppColor.gray, thickness: 0.4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Size info", style: TextStyleTheme.textStyle16Regular),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: AppColor.black,
                ),
              ),
            ],
          ),
          Divider(color: AppColor.gray, thickness: 0.4),
          verticalSpace(28),
          AppButton(
            text: "ADD TO CART",
            textStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
