import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/custom_list_tile.dart';
import '../widget/my_profile_items.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
          Text(
              "My profile",
              style: TextStyleTheme.textStyle34Bold,
          ),
          verticalSpace(24),
          CustomListTile(
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(25.r),
              child: CircleAvatar(
                backgroundColor: AppColor.white,
                radius: 25.r,
                child: AppImage(
                  AppImages.menShirt,
                  width: double.maxFinite.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            titleText: "Omar Elgmmal",
            titleStyle: TextStyleTheme.textStyle18SemiBold,
            subTitleText: "omarelgmmal23@gmail.com",
            subTitleStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.gray,
            ),
          ),
          verticalSpace(28),
          MyProfileItems(),
        ],
      ),
    );
  }
}
