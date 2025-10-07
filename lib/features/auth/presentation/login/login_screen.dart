import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/gen/colors.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              Image.asset(
                Assets.images.topBg.path,
                width: double.maxFinite,
                fit: BoxFit.cover,
              ),
              Positioned(
                bottom: 30.h,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Login",
                    style: TextFontStyle.headline32w600CFFFFFFInter,
                  ),
                ),
              ),
              
            ],
          ),
          UIHelper.verticalSpace(68.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              //

              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Email ID",
                  style: TextFontStyle.headline14w500C212B36Inter,
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  hintText: "Email",
                  textInputAction: TextInputAction.done,
                ),
                UIHelper.verticalSpace(20.h),

                Text(
                  "Password",
                  style: TextFontStyle.headline14w500C212B36Inter,
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  hintText: "Email",
                  textInputAction: TextInputAction.done,
                ),
                UIHelper.verticalSpace(20.h),
                CustomButton(onTap: () {}, btnName: 'Log In'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
