import 'package:ecommerce_flutter/core/logic/helper_methods.dart';
import 'package:flutter/material.dart';
import '../view/widget/my_order_screen.dart';
import '../view/widget/setting_screen.dart';

class MyProfileItemModel {
  final String title;
  final String subTitle;
  final VoidCallback onTap;

  MyProfileItemModel({
    required this.title,
    required this.subTitle,
    required this.onTap,
  });
}

final List<MyProfileItemModel> myProfileItemList = [
  MyProfileItemModel(
      title: "My orders",
      subTitle: "Already have 12 orders",
      onTap: () {
        navigateTo(toPage: MyOrderScreen());
      },
  ),
  MyProfileItemModel(
      title: "Shipping addresses",
      subTitle: "3 ddresses",
      onTap: () {},
  ),
  MyProfileItemModel(
      title: "Payment methods",
      subTitle: "Visa  **34",
      onTap: () {},
  ),
  MyProfileItemModel(
      title: "Promocodes",
      subTitle: "You have special promocodes",
      onTap: () {},
  ),
  MyProfileItemModel(
      title: "My reviews",
      subTitle: "Reviews for 4 items",
      onTap: () {},
  ),
  MyProfileItemModel(
      title: "Settings",
      subTitle: "Notifications, password",
      onTap: () {
        navigateTo(toPage: SettingScreen());
      },
  ),
];