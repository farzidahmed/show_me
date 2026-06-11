import 'dart:developer';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

class UserVerifyScreen extends StatefulWidget {
  final String email;
  final String name;
  const UserVerifyScreen({super.key, required this.email, required this.name});

  @override
  State<UserVerifyScreen> createState() => _UserVerifyScreenState();
}

class _UserVerifyScreenState extends State<UserVerifyScreen> {
  final _otpverifyController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpverifyController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("Name controller ${widget.name}");
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      body: SafeArea(
        child: Padding(
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIHelper.verticalSpaceMediumLarge,

                Center(
                  child: Text(
                    "Enter Your Code",
                    style: TextFontStyle.headline32w600CFFFFFFsfPro,
                  ),
                ),

                UIHelper.verticalSpaceMediumLarge,
                Text(
                  textAlign: TextAlign.center,
                  "Enter confirmation code sent to your email address ${widget.email}",
                  style: TextFontStyle.headline14w400c3D4040sfPro,
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceLarge,
                Pinput(
                  isCursorAnimationEnabled: true,
                  controller: _otpverifyController,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  separatorBuilder: (index) => UIHelper.horizontalSpaceSmall,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your 8 digit otp code";
                    }
                    return null;
                  },

                  length: 6,
                  mainAxisAlignment: MainAxisAlignment.center,
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  onCompleted: (pin) {
                    debugPrint('onCompleted: $pin');
                  },
                  onChanged: (value) {
                    debugPrint('onChanged: $value');
                  },
                  cursor: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        alignment: Alignment.bottomCenter,
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        margin: EdgeInsets.only(bottom: 16.h),
                        width: 16.w,
                        height: 2.h,
                        color: AppColor.primaryCOlor,
                      ),
                    ],
                  ),
                  defaultPinTheme: PinTheme(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    width: 48.w,
                    height: 56.h,
                    textStyle: TextStyle(
                      fontSize: 24.sp,
                      color: AppColor.c52595F,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColor.cFFFFFF, width: 1.w),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    width: 48.w,
                    height: 56.h,
                    textStyle: TextStyle(
                      fontSize: 24.sp,
                      color: AppColor.c52595F,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColor.cC4CDD5, width: 1.w),
                    ),
                  ),
                  submittedPinTheme: PinTheme(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    width: 48.w,
                    height: 56.h,
                    textStyle: TextStyle(
                      fontSize: 24.sp,
                      color: AppColor.c52595F,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColor.cC4CDD5, width: 1.w),
                    ),
                  ),

                  errorPinTheme: PinTheme(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    width: 48.w,
                    height: 56.h,
                    textStyle: TextStyle(fontSize: 24.sp, color: Colors.red),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red, width: 1.w),
                    ),
                  ),
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                RichText(
                  text: TextSpan(
                    text: "Didn’t receive it? Try again  ",
                    style: TextFontStyle.headline14w400c3D4040sfPro,
                    children: [
                      TextSpan(
                        text: "Resend",
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () {
                                // NavigationService.navigateTo(
                                //   Routes.signupScreen,
                                // );
                                resendRx
                                    .resendOtp(
                                      email: widget.email,
                                      otpType: 'email_verify',
                                    )
                                    .waitingForSucess()
                                    .then((success) {
                                      if (success) {
                                        ToastUtil.showLongToast("Resend Otp");
                                        log("Api call hobe");
                                      }
                                    });
                              },
                        style: TextFontStyle.headline14w400c3D4040sfPro
                            .copyWith(decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
                UIHelper.verticalSpace(104.h),
                CustomButton(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      verifyOtpRx
                          .userVerifyOtp(
                            email: widget.email,
                            otp: _otpverifyController.text,
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              NavigationService.navigateToWithArgs(
                                Routes.confirmScreen,
                                {"nameText": widget.name},
                              );
                            }
                          });
                    }
                  },
                  btnName: "Next",
                  borderRadius: 100.r,
                ),
                UIHelper.verticalSpaceMedium,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
