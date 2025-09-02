import 'package:ecommerce_flutter/models/order_details_model.dart';
import 'package:flutter/material.dart';
import '../../core/utils/spacing.dart';
import 'delivered_item.dart';

class DeliveredTabView extends StatelessWidget {
  final String typeMyOrders;
  const DeliveredTabView({super.key, required this.typeMyOrders});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => DeliveredItem(
        typeMyOrders: typeMyOrders,
        model: orderDetailsList[index],
      ),
      separatorBuilder: (context, index) => verticalSpace(24),
      itemCount: orderDetailsList.length,
    );
  }
}
