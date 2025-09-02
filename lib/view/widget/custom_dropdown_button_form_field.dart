import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class CustomDropdownButtonFormField extends StatelessWidget {
  final String labelText;
  final List<DropdownMenuItem<String>>? items;
  final void Function(String?)? onChanged;

  const CustomDropdownButtonFormField({
    super.key,
    required this.labelText,
    this.items,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      width: 138.w,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8.r)),
      child: DropdownButtonFormField(
        style: TextStyleTheme.textStyle14Medium,
        borderRadius: BorderRadius.circular(8.r),
        decoration: InputDecoration(
          labelStyle: TextStyleTheme.textStyle14Medium,
          labelText: labelText,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: AppColor.gray, width: 0.4),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: AppColor.gray, width: 0.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(color: AppColor.primary, width: 0.4),
          ),
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }
}
