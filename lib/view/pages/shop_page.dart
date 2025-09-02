import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import '../../core/design/custom_app_bar.dart';
import '../widget/shop_women_tab_view.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> with SingleTickerProviderStateMixin{

  int selectTab = 0;
  late TabController controller;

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
      appBar: CustomAppBar(
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyleTheme.textStyle18SemiBold,
        ),
        actions: [
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.search,color: AppColor.black),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColor.white,
            child: TabBar(
              controller: controller,
                indicatorColor: AppColor.primary,
                labelColor: AppColor.black,
                dividerColor: AppColor.white,
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.tab,
                labelStyle: TextStyleTheme.textStyle16SemiBold,
                tabs: [
                  Tab(text: "Women"),
                  Tab(text: "Men"),
                  Tab(text: "Kids"),
                ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: controller,
                children: [
                  ShopWomenTabView(),
                  ShopWomenTabView(),
                  ShopWomenTabView(),
                ],
            ),
          ),
        ],
      ),
    );
  }
}
