class BottomSheetModel {
  final String text;

  BottomSheetModel({required this.text});
}

final List<BottomSheetModel> bottomSheetList = [
  BottomSheetModel(text: "Popular"),
  BottomSheetModel(text: "Newest"),
  BottomSheetModel(text: "Customer review"),
  BottomSheetModel(text: "Price: lowest to high"),
  BottomSheetModel(text: "Price: highest to low"),
];