import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_input.dart';
import '../../core/utils/app_color.dart';

class EnterPromoCode extends StatefulWidget {
  const EnterPromoCode({super.key});

  @override
  State<EnterPromoCode> createState() => _EnterPromoCodeState();
}

class _EnterPromoCodeState extends State<EnterPromoCode> {

  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 25.h),
      padding: EdgeInsets.only(left: 10.w, top: 10.h),
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 1),
            blurRadius: 1,
          ),
        ],
      ),
      child: AppInput(
        labelText: "Enter your promo code",
        keyboardType: TextInputType.text,
        controller: textController,
        textInputAction: TextInputAction.done,
        suffixIcon: IconButton(
          padding: EdgeInsets.only(bottom: 0.h),
          onPressed: () {Navigator.pop(context);},
          icon: Icon(
            Icons.arrow_forward_outlined,
            color: AppColor.black,
          ),
        ),
      ),
    );
  }
}
