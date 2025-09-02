import 'package:ecommerce_flutter/core/design/custom_rich_text.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/text_style_theme.dart';

class SectionView extends StatelessWidget {
  final String text, subText;
  final VoidCallback onPressed;

  const SectionView({
    super.key,
    required this.text,
    required this.subText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w,right: 5.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomRichText(text: text, subText: subText),
          TextButton(
            onPressed: onPressed,
            child: Text(
              "View all",
              style: TextStyleTheme.textStyle11Regular.copyWith(
                color: AppColor.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
