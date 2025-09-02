import 'package:ecommerce_flutter/core/design/app_input.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/view/widget/setting_notification_row.dart';
import 'package:ecommerce_flutter/view/widget/show_modal_change_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {

  final fullNameController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final passwordController = TextEditingController();
  bool isSales = false;
  bool isNewArrivals = false;
  bool isDeliveryStatusChanges = false;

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
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        children: [
          Text(
            "Settings",
            style: TextStyleTheme.textStyle34Bold,
          ),
          verticalSpace(24),
          Text(
            "Personal Information",
            style: TextStyleTheme.textStyle16SemiBold,
          ),
          AppInput(
            labelText: "Full Name",
            controller: fullNameController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.name,
            paddingTop: 21.h,
            paddingBottom: 24.h,
          ),
          AppInput(
            labelText: "Date of Birth",
            controller: dateOfBirthController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.datetime,
            paddingBottom: 54.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Password",
                style: TextStyleTheme.textStyle16SemiBold,
              ),
              TextButton(
                  onPressed: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (context) => ShowModalChangePassword(),
                    );
                  },
                  child: Text(
                    "Change",
                    style: TextStyleTheme.textStyle14Regular.copyWith(
                      color: AppColor.gray,
                    ),
                  ),
              ),
            ],
          ),
          AbsorbPointer(
            absorbing: true,
            child: AppInput(
              labelText: "**************",
              controller: passwordController,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.visiblePassword,
              paddingBottom: 55.h,
              paddingTop: 21.h,
            ),
          ),
          Text(
            "Notifications",
            style: TextStyleTheme.textStyle16SemiBold,
          ),
          verticalSpace(23),
          SettingNotificationRow(
            text: "Sales",
            onChanged: (value) {
              setState(() {
                isSales = value;
              });
            },
            isSwitch: isSales,
          ),
          SettingNotificationRow(
            text: "New arrivals",
            onChanged: (value) {
              setState(() {
                isNewArrivals = value;
              });
            },
            isSwitch: isNewArrivals,
          ),
          SettingNotificationRow(
            text: "Delivery status changes",
            onChanged: (value) {
              setState(() {
                isDeliveryStatusChanges = value;
              });
            },
            isSwitch: isDeliveryStatusChanges,
          ),
        ],
      ),
    );
  }
}
