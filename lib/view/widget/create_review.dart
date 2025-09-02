import 'dart:io';

import 'package:ecommerce_flutter/core/design/app_input.dart';
import 'package:ecommerce_flutter/view/widget/popup_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/design/app_button.dart';
import '../../core/design/rat_bar.dart';
import '../../core/utils/app_color.dart';
import '../../core/utils/spacing.dart';
import '../../core/utils/text_style_theme.dart';
import 'image_picker_view.dart';

class CreateReview extends StatefulWidget {
  const CreateReview({super.key});

  @override
  State<CreateReview> createState() => _CreateReviewState();
}

class _CreateReviewState extends State<CreateReview> {
  final textMessage = TextEditingController();
  List imageArr = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.h),
      margin: EdgeInsets.only(top: 180.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(35.r),
          topLeft: Radius.circular(35.r),
        ),
        color: AppColor.white,
      ),
      child: Column(
        children: [
          Text(
            textAlign: TextAlign.center,
            "What is you rate?",
            style: TextStyleTheme.textStyle18SemiBold,
          ),
          verticalSpace(17),
          RatBar(itemSize: 50, mainAxisAlignment: MainAxisAlignment.center),
          verticalSpace(33),
          Text(
            textAlign: TextAlign.center,
            "Please share your opinion\nabout the product",
            style: TextStyleTheme.textStyle18SemiBold,
          ),
          Container(
            margin: EdgeInsets.only(top: 18.h, bottom: 36.h),
            height: 154.h,
            width: 343.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: AppColor.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: AppInput(
              labelText: "Your review",
              controller: textMessage,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.send,
            ),
          ),
          GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemCount: imageArr.length + 1,
            itemBuilder: (context, index) {
              var isAdd = imageArr.length == index;
              return isAdd
                  ? InkWell(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          PopupLayout(
                            child: ImagePickerView(
                              didSelect: (imagePath) {
                                imageArr.add(File(imagePath));
                                if (mounted) {
                                  setState(() {});
                                }
                              },
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(5.r),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 2),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 50.h,
                              width: 50.h,
                              decoration: BoxDecoration(
                                color: AppColor.primary,
                                borderRadius: BorderRadius.circular(25.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                              ),
                            ),
                            verticalSpace(12),
                            Text(
                              "Add your photos",
                              textAlign: TextAlign.center,
                              style: TextStyleTheme.textStyle11SemiBold
                                  .copyWith(color: AppColor.black),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Container(
                      padding: EdgeInsets.all(4.h),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(5.r),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 2),
                        ],
                      ),
                      child: Image.file(
                        imageArr[index],
                        width: double.maxFinite.w,
                        height: double.maxFinite.h,
                        fit: BoxFit.cover,
                      ),
                    );
            },
          ),
          verticalSpace(40),
          AppButton(
            text: "SEND REVIEW",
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
