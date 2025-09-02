import 'package:ecommerce_flutter/core/design/app_image.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:ecommerce_flutter/view/pages/bag_page.dart';
import 'package:ecommerce_flutter/view/pages/favorites_page.dart';
import 'package:ecommerce_flutter/view/pages/main_page.dart';
import 'package:ecommerce_flutter/view/pages/profile_page.dart';
import 'package:ecommerce_flutter/view/pages/shop_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  int currentIndex = 0;

  List<Widget> pages = const [
    MainPage(),
    ShopPage(),
    BagPage(),
    FavoritesPage(),
    ProfilePage(),
  ];

  List<String> titles = [
    "Home",
    "Shop",
    "Bag",
    "Favourites",
    "Profile",
  ];

  List<String> icons = [
    AppImages.home,
    AppImages.shop,
    AppImages.bag,
    AppImages.favourite,
    AppImages.profile,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.r),
            topRight: Radius.circular(10.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 20,
              spreadRadius: 0,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          onTap: (value) {
            currentIndex = value;
            setState(() {});
          },
          elevation: 0.0,
          selectedLabelStyle: TextStyleTheme.textStyle12Bold,
          unselectedLabelStyle: TextStyleTheme.textStyle10Medium,
          backgroundColor: AppColor.white,
          selectedItemColor: AppColor.primary,
          unselectedItemColor: AppColor.gray,
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,
          items: List.generate(
            pages.length,
                (index) => BottomNavigationBarItem(
              icon: AppImage(
                height: 25.h,
                width: 25.h,
                fit: BoxFit.contain,
                icons[index],
                color: currentIndex == index
                    ? AppColor.primary
                    : AppColor.gray,
              ),
              label: titles[index],
            ),
          ),
        ),
      ),
    );
  }
}
