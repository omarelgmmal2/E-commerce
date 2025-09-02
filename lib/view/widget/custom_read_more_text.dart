import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import '../../core/utils/text_style_theme.dart';

class CustomReadMoreText extends StatelessWidget {
  final String text;
  final int trimLines;

  const CustomReadMoreText({
    super.key,
    required this.text,
    this.trimLines = 4,
  });

  @override
  Widget build(BuildContext context) {
    return ReadMoreText(
      text,
      trimLines: trimLines,
      trimMode: TrimMode.Line,
      trimCollapsedText: "Show more",
      trimExpandedText: "Less",
      style: TextStyleTheme.textStyle14Regular,
      moreStyle: TextStyleTheme.textStyle14Medium,
      lessStyle: TextStyleTheme.textStyle14Medium,
    );
  }
}
