import 'package:ecommerce_flutter/models/my_profile_item_model.dart';
import 'package:flutter/material.dart';
import '../../core/design/custom_list_tile.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class MyProfileItems extends StatelessWidget {
  const MyProfileItems({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => CustomListTile(
          onTap: myProfileItemList[index].onTap,
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: AppColor.gray,
          ),
          titleText: myProfileItemList[index].title,
          titleStyle: TextStyleTheme.textStyle16SemiBold,
          subTitleText: myProfileItemList[index].subTitle,
          subTitleStyle: TextStyleTheme.textStyle11Regular,
        ),
        itemCount: myProfileItemList.length,
      ),
    );
  }
}
