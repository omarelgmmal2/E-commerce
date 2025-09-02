import 'package:flutter/material.dart';
import '../../core/utils/text_style_theme.dart';

class CustomTotalPrice extends StatelessWidget {
  final String desc;
  final double price;
  const CustomTotalPrice({super.key, required this.desc, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          desc,
          style: TextStyleTheme.textStyle14Regular,
        ),
        Text(
          "\$$price",
          style: TextStyleTheme.textStyle16SemiBold,
        ),
      ],
    );
  }
}
