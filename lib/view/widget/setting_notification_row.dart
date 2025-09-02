import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import '../../core/utils/text_style_theme.dart';

class SettingNotificationRow extends StatelessWidget {
  final String text;
  final Function(bool)? onChanged;
  final bool isSwitch;

  const SettingNotificationRow({
    super.key,
    required this.text,
    this.onChanged,
    this.isSwitch = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyleTheme.textStyle14Regular),
        Switch(
            value: isSwitch,
            onChanged: onChanged,
          activeColor: AppColor.success,
        ),
      ],
    );
  }
}
