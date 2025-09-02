import 'package:flutter/material.dart';
import '../utils/text_style_theme.dart';

class CustomRichText extends StatelessWidget {
  final String? text, subText;

  const CustomRichText({
    super.key,
    required this.text,
    required this.subText,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: text,
              style: TextStyleTheme.textStyle16SemiBold,
            ),
            TextSpan(
              text: "\n",
            ),
            TextSpan(
              text: subText,
              style: TextStyleTheme.textStyle11Regular,
            ),
          ],
        ),
      ),
    );
  }
}
