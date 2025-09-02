import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import 'delivered_tab_view.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> with SingleTickerProviderStateMixin {

  int selectTab = 0;
  late TabController controller;

  final List<String> myOrdersList = [
    "Delivered",
    "Processing",
    "Cancelled",
  ];

  @override
  void initState() {
    controller = TabController(length: 3, vsync: this);
    controller.addListener(() {
      setState(() {
        selectTab = controller.index;
      });
    },);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                "My Orders",
                style: TextStyleTheme.textStyle34Bold,
            ),
            verticalSpace(24),
            Container(
              margin: EdgeInsets.only(bottom: 30.h),
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColor.black,
                borderRadius: BorderRadiusGeometry.circular(30.r),
              ),
              child: TabBar(
                controller: controller,
                indicatorColor: AppColor.primary,
                labelColor: AppColor.white,
                dividerColor: AppColor.white,
                unselectedLabelColor: AppColor.gray,
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.label,
                labelStyle: TextStyleTheme.textStyle16SemiBold,
                tabs: [
                  Tab(text: myOrdersList[0]),
                  Tab(text: myOrdersList[1]),
                  Tab(text: myOrdersList[2]),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: controller,
                children: [
                  DeliveredTabView(
                    typeMyOrders: myOrdersList[0],
                  ),
                  DeliveredTabView(
                    typeMyOrders: myOrdersList[1],
                  ),
                  DeliveredTabView(
                    typeMyOrders: myOrdersList[2],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
