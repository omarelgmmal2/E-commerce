class OrderDetailsModel {
  final String orderNumber;
  final String trackingNumber;
  final String dateOfBirth;
  final int quantity;
  final double price;

  OrderDetailsModel({
    required this.orderNumber,
    required this.trackingNumber,
    required this.dateOfBirth,
      required this.quantity,
    required this.price,
  });
}

final List<OrderDetailsModel> orderDetailsList = [
  OrderDetailsModel(
      orderNumber: "Order №1947034",
      trackingNumber: "IW3475453455",
      dateOfBirth: "05-12-2019",
      quantity: 3,
      price: 112,
  ),
  OrderDetailsModel(
      orderNumber: "Order №1578126",
      trackingNumber: "IW1547896315",
      dateOfBirth: "01-10-2020",
      quantity: 4,
      price: 120,
  ),
  OrderDetailsModel(
      orderNumber: "Order №1459786",
      trackingNumber: "IW1458712365",
      dateOfBirth: "09-5-2022",
      quantity: 6,
      price: 150,
  ),
];