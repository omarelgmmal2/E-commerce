import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../core/design/app_button.dart';
import '../../core/design/app_input.dart';
import '../../core/logic/helper_methods.dart';
import '../../core/regex/app_regex.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/app_strings.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import '../login/login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final emailFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(automaticallyImplyLeading: true),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 20.h),
        children: [
          Text(
            "Forgot password",
            style: TextStyleTheme.textStyle34Bold,
          ),
          verticalSpace(73),
          Text(
            AppStrings.forgetPasswordSubTitle,
            style: TextStyleTheme.textStyle14Medium,
          ),
          Form(
            key: formKey,
            child: Column(
              children: [
                AppInput(
                  labelText: AppStrings.email,
                  controller: emailController,
                  focusNode: emailFocusNode,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isEmailValid(value)) {
                      return "ادخل بريدك الالكتروني";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  paddingTop: 16.h,
                  paddingBottom: 55.h,
                ),
              ],
            ),
          ),
          AppButton(
            text: AppStrings.send,
            textStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.white,
            ),
            onPressed: () async{
              if (formKey.currentState!.validate()){
                await Fluttertoast.showToast(
                  msg: "Sent successfully",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.SNACKBAR,
                  timeInSecForIosWeb: 1,
                  backgroundColor: Colors.green,
                  textColor: AppColor.white,
                  fontSize: 16.sp,
                );
                navigateTo(toPage: LoginScreen());
              }
            },
          ),
        ],
      ),
    );
  }
}
