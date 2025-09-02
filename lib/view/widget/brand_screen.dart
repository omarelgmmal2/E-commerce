import 'package:ecommerce_flutter/core/design/app_input.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/font_weight_helper.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/view/widget/filter_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/custom_app_bar.dart';
import '../../core/utils/text_style_theme.dart';

class BrandScreen extends StatefulWidget {
  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  List valueArr = [
    "adids",
    "adidas Originals",
    "Blend",
    "Boutique Moschino",
    "Champion",
    "Diesel",
    "Jack & Jones",
    "Naf Naf",
    "Red Valentino",
    "s.Oliver",
  ];

  List selectArr = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: Text("Brand", style: TextStyleTheme.textStyle18SemiBold),
      ),
      bottomNavigationBar: FilterBottomNavBar(),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
          AppInput(
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            labelText: "Search",
            prefixIcon: Icon(Icons.search, color: AppColor.gray, size: 20),
          ),
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            itemBuilder: (context, index) {
              var obj = valueArr[index];
              var isSelect = selectArr.contains(index);
              return InkWell(
                onTap: () {
                  setState(() {
                    if (isSelect) {
                      selectArr.remove(index);
                    } else {
                      selectArr.add(index);
                    }
                  });
                },
                child: SizedBox(
                  height: 60.h,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          obj.toString(),
                          style: TextStyleTheme.textStyle16Regular.copyWith(
                            color: isSelect ? AppColor.primary : AppColor.black,
                            fontWeight: isSelect ? FontWeightHelper.semiBold
                                : FontWeightHelper.regular
                          ),
                        ),
                      ),

                      Icon(
                        isSelect
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: isSelect ? AppColor.primary : AppColor.gray,
                      ),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => horizontalSpace(16),
            itemCount: valueArr.length,
          ),
        ],
      ),
    );
  }
}
