import 'package:flutter/material.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class CustomFilters extends StatelessWidget {
  final String? text;
  final IconData icon;
  final VoidCallback onPressed;

  const CustomFilters({
    super.key,
    this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: AppColor.black),
        ),
        text == null
            ? SizedBox.shrink()
            : Text(
                text.toString(),
                style: TextStyleTheme.textStyle11Regular.copyWith(
                  color: AppColor.black,
                ),
              ),
      ],
    );
  }
}
