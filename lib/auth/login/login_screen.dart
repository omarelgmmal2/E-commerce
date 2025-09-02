import 'package:ecommerce_flutter/auth/forgot_password/forgot_password_screen.dart';
import 'package:ecommerce_flutter/core/design/custom_app_bar.dart';
import 'package:ecommerce_flutter/core/utils/app_strings.dart';
import 'package:ecommerce_flutter/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../core/design/app_button.dart';
import '../../core/design/app_input.dart';
import '../../core/design/custom_social_account.dart';
import '../../core/logic/helper_methods.dart';
import '../../core/regex/app_regex.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/app_images.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(automaticallyImplyLeading: true),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
        children: [
          Text(
            "Login",
            style: TextStyleTheme.textStyle34Bold,
          ),
          Form(
            key: formKey,
            child: Column(
              children: [
                AppInput(
                  labelText: AppStrings.email,
                  controller: emailController,
                  focusNode: emailFocusNode,
                  onFieldSubmitted: (p0) {
                    FocusScope.of(
                      context,
                    ).requestFocus(passwordFocusNode);
                  },
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isEmailValid(value)) {
                      return "ادخل بريدك الالكتروني";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  paddingTop: 73.h,
                ),
                AppInput(
                  labelText: AppStrings.password,
                  isPassword: true,
                  controller: passwordController,
                  focusNode: passwordFocusNode,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !AppRegex.isPasswordValid(value)) {
                      return "ادخل كلمه المرور";
                    }
                    return null;
                  },
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  paddingBottom: 16.h,
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              navigateTo(toPage: ForgotPasswordScreen());
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  AppStrings.forgotYourPassword,
                  style: TextStyleTheme.textStyle14Medium,
                ),
                Icon(Icons.arrow_right_alt,color: AppColor.primary,size: 24,),
              ],
            ),
          ),
          verticalSpace(28),
          AppButton(
            text: AppStrings.login,
            textStyle: TextStyleTheme.textStyle14Medium.copyWith(
              color: AppColor.white,
            ),
            onPressed: () async{
              if (formKey.currentState!.validate()){
                await Fluttertoast.showToast(
                  msg: "Login is successfully",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.SNACKBAR,
                  timeInSecForIosWeb: 1,
                  backgroundColor: Colors.green,
                  textColor: AppColor.white,
                  fontSize: 16.sp,
                );
                navigateTo(toPage: HomeView());
              }
            },
          ),
          verticalSpace(100),
          Text(
            textAlign: TextAlign.center,
            "Or login with social account",
            style: TextStyleTheme.textStyle14Medium,
          ),
          verticalSpace(16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomSocialAccount(
                image: AppImages.google,
              ),
              CustomSocialAccount(
                image: AppImages.facebook,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
