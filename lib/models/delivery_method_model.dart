import 'package:ecommerce_flutter/core/utils/app_images.dart';

class DeliveryMethodModel {
  final String icon;
  final String days;

  DeliveryMethodModel({required this.icon,required this.days});
}

final List<DeliveryMethodModel> deliveryMethodList = [
  DeliveryMethodModel(
      icon: AppImages.fedex,
      days: " 2-3 days",
  ),
  DeliveryMethodModel(
      icon: AppImages.usps,
      days: " 1-3 days",
  ),
  DeliveryMethodModel(
      icon: AppImages.dhl,
      days: " 1-2 days",
  ),
];