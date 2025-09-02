import 'package:flutter/material.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class SectionTextAndIcon extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const SectionTextAndIcon({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyleTheme.textStyle16Regular),
        IconButton(
          onPressed: onPressed,
          icon: Icon(Icons.arrow_forward_ios, size: 14, color: AppColor.black),
        ),
      ],
    );
  }
}
