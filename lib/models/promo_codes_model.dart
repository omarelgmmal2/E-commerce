import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:flutter/material.dart';

class PromoCodesModel {
  final String? image;
  final String offer;
  final String  daysRemaining;
  final String promoCode;
  final int discount;
  final Color? color;

  PromoCodesModel({
    this.image,
    required this.offer,
    required this.promoCode,
    required this.discount,
    required this.daysRemaining,
    this.color
  });
}

final List<PromoCodesModel> promoCodesList = [
  PromoCodesModel(
      offer: "Personal offer",
      promoCode: "mypromocode2020",
    discount: 10,
    color: AppColor.primary,
    daysRemaining: "6 days remaining"
  ),
  PromoCodesModel(
      image: AppImages.summerSale,
      offer: "Summer Sale",
      promoCode: "summer2020",
    discount: 15,
      daysRemaining: "22 days remaining"
  ),
  PromoCodesModel(
    offer: "Personal offer",
    promoCode: "mypromocode2020",
    discount: 22,
    color: AppColor.black,
      daysRemaining: "14 days remaining"
  ),
];