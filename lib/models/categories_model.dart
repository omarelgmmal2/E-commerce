import 'package:ecommerce_flutter/core/utils/app_images.dart';

class CategoriesModel {
  final String name;
  final String? subName;
  final String? image;
  final bool? isOffer;

  CategoriesModel({
    required this.name,
    this.subName,
    this.image,
    this.isOffer,
  });
}

enum CategoriesType{women,men,kids}

final List<CategoriesModel> categoriesList = [
  CategoriesModel(
      name: "SUMMER SALES",
      subName: "Up to 50% off",
      image: "",
      isOffer: true,
  ),
  CategoriesModel(
      name: "New",
      subName: "",
      image: AppImages.New,
      isOffer: false,
  ),
  CategoriesModel(
      name: "Clothes",
      subName: "",
      image: AppImages.clothes,
      isOffer: false,
  ),
  CategoriesModel(
      name: "Shoes",
      subName: "",
      image: AppImages.shoes,
      isOffer: false,
  ),
  CategoriesModel(
      name: "Accesories",
      subName: "",
      image: AppImages.accesories,
      isOffer: false,
  ),
];