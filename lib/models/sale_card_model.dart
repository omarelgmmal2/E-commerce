import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:flutter/material.dart';

class SaleCardModel {
  final Color? color;
  final String? newOrSaleLabel;
  final String brandName;
  final String item;
  final String image;
  final double price;
  final double? discountPrice;

  SaleCardModel({
    this.color,
    this.newOrSaleLabel,
   required this.brandName,
   required this.item,
   required this.image,
   required this.price,
    this.discountPrice,
  });
}

final List<SaleCardModel> saleCardList = [
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-20%",
    brandName: "Dorothy Perkins",
    item: "Evening Dress",
      image: AppImages.eveningDress,
      price: 12,
      discountPrice: 15,
  ),
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-15%",
    brandName: "Sitlly",
    item: "Sport Dress",
      image: AppImages.sportDress,
      price: 19,
      discountPrice: 22,
  ),
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-20%",
    brandName: "Dorothy Perkins",
    item: "Evening Dress",
    image: AppImages.eveningDress,
    price: 12,
    discountPrice: 15,
  ),
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-30%",
    brandName: "Dorothy Perkins",
    item: "T-Shirt",
    image: AppImages.tShirt,
    price: 14,
    discountPrice: 21,
  ),
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-40%",
    brandName: "&Berries",
    item: "T-Shirt",
    image: AppImages.blackShirt,
    price: 39,
    discountPrice: 55,
  ),
  SaleCardModel(
    color: AppColor.primary,
    newOrSaleLabel: "-20%",
    brandName: "Mango",
    item: "T-Shirt SPANISH",
    image: AppImages.tShirtSpanish,
    price: 17,
    discountPrice: 25,
  ),
];

final List<SaleCardModel> newCardList = [
  SaleCardModel(
    color: AppColor.black,
    newOrSaleLabel: "New",
    brandName: "OVS",
    item: "Blouse",
      image: AppImages.girlClothes,
      price: 30,
  ),
  SaleCardModel(
    color: AppColor.black,
    newOrSaleLabel: "New",
    brandName: "Mango Boy",
    item: "T-Shirt Sailing",
      image: AppImages.menShirt,
      price: 25,
  ),
  SaleCardModel(
    color: AppColor.black,
    newOrSaleLabel: "New",
    brandName: "OVS",
    item: "Blouse",
    image: AppImages.girlClothes,
    price: 30,
  ),
  SaleCardModel(
    color: AppColor.black,
    newOrSaleLabel: "New",
    brandName: "Mango",
    item: "Longsleeve Violeta",
    image: AppImages.longsLeeveVioleta,
    price: 46,
  ),
  SaleCardModel(
    color: AppColor.black,
    newOrSaleLabel: "New",
    brandName: "LIME",
    item: "Shirt",
    image: AppImages.shirt,
    price: 10,
  ),
];