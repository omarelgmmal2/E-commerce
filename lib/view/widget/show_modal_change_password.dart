import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../auth/forgot_password/forgot_password_screen.dart';
import '../../core/design/app_button.dart';
import '../../core/design/app_input.dart';
import '../../core/logic/helper_methods.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/text_style_theme.dart';

class ShowModalChangePassword extends StatefulWidget {
  const ShowModalChangePassword({super.key});

  @override
  State<ShowModalChangePassword> createState() =>
      _ShowModalChangePasswordState();
}

class _ShowModalChangePasswordState extends State<ShowModalChangePassword> {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final repeatNewPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.h),
      width: double.infinity.w,
      child: Column(
        children: [
          Text("Password Change", style: TextStyleTheme.textStyle18SemiBold),
          AppInput(
            labelText: "Old Password",
            controller: oldPasswordController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.visiblePassword,
            paddingBottom: 14.h,
            paddingTop: 18.h,
          ),
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: TextButton(
              onPressed: () {
                navigateTo(toPage: ForgotPasswordScreen());
              },
              child: Text(
                "Forgot Password?",
                style: TextStyleTheme.textStyle14Regular.copyWith(
                  color: AppColor.gray,
                ),
              ),
            ),
          ),
          AppInput(
            labelText: "New Password",
            controller: newPasswordController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.visiblePassword,
            paddingBottom: 24.h,
            paddingTop: 18.h,
          ),
          AppInput(
            labelText: "Repeat New Password",
            controller: repeatNewPasswordController,
            textInputAction: TextInputAction.done,
            keyboardType: TextInputType.visiblePassword,
            paddingBottom: 32.h,
          ),
          AppButton(
            text: "SAVE PASSWORD",
            textStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.white,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
