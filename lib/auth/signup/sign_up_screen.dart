import 'package:ecommerce_flutter/core/design/app_input.dart';
import 'package:ecommerce_flutter/core/design/custom_social_account.dart';
import 'package:ecommerce_flutter/core/utils/app_color.dart';
import 'package:ecommerce_flutter/core/utils/app_images.dart';
import 'package:ecommerce_flutter/core/utils/spacing.dart';
import 'package:ecommerce_flutter/core/utils/text_style_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../core/design/app_button.dart';
import '../../core/logic/helper_methods.dart';
import '../../core/regex/app_regex.dart';
import '../../core/utils/app_strings.dart';
import '../login/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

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
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
          children: [
            Text(
              "Sign up",
              style: TextStyleTheme.textStyle34Bold,
            ),
            Form(
              key: formKey,
              child: Column(
                children: [
                  AppInput(
                    labelText: AppStrings.name,
                    controller: nameController,
                    focusNode: nameFocusNode,
                    onFieldSubmitted: (p0) {
                      FocusScope.of(context).requestFocus(emailFocusNode);
                    },
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          !AppRegex.isUserNameValid(value)) {
                        return "ادخل الاسم ثنائي";
                      }
                      return null;
                    },
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    paddingTop: 73.h,
                  ),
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
                navigateTo(toPage: LoginScreen());
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    AppStrings.alreadyHaveAnAccount,
                    style: TextStyleTheme.textStyle14Medium,
                  ),
                  Icon(Icons.arrow_right_alt,color: AppColor.primary,size: 24,),
                ],
              ),
            ),
            verticalSpace(28),
            AppButton(
              text: AppStrings.signUp,
              textStyle: TextStyleTheme.textStyle14Medium.copyWith(
                color: AppColor.white,
              ),
              onPressed: () async{
                if (formKey.currentState!.validate()){
                  await Fluttertoast.showToast(
                    msg: "The account has been created successfully",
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
            verticalSpace(100),
            Text(
              textAlign: TextAlign.center,
              "Or sign up with social account",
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
      ),
    );
  }
}
