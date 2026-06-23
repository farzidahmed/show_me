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

class OtpVerifyScreen extends StatefulWidget {
  final String email;
  const OtpVerifyScreen({super.key, required this.email});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final _otpverifyController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _otpverifyController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                      return "Please enter the 6-digit code";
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
                        color: AppColor.cFFFFFF,
                      ),
                    ],
                  ),
                  defaultPinTheme: PinTheme(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    width: 48.w,
                    height: 48.h,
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
                    height: 48.h,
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
                    height: 48.h,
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
                    height: 48.h,
                    textStyle: TextStyle(fontSize: 24.sp, color: Colors.red),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red, width: 1.w),
                    ),
                  ),
                ),
                UIHelper.verticalSpaceSmall,

                // Text(
                //   "Didn’t receive it? Check your spam folder or resend the code",
                //   style: TextFontStyle.headline14w400c3D4040sfPro,
                // ),
                // RichText(
                //   textAlign: TextAlign.start,
                //   text: TextSpan(
                //     text:
                //         "Didn’t receive it? Check your spam folder or resend the code ",
                //     style: TextFontStyle.headline14w400c3D4040sfPro,
                //     children: [
                //       TextSpan(
                //         recognizer:
                //             TapGestureRecognizer()
                //               ..onTap = () {
                //                 // NavigationService.navigateTo(
                //                 //   Routes.termdAndConditionScreen,
                //                 // );
                //                 resendRx
                //                     .resendOtp(
                //                       email: widget.email,
                //                       otpType: "otp_verify",
                //                     )
                //                     .waitingForSucess()
                //                     .then((success) {
                //                       if (success) {
                //                         ToastUtil.showLongToast(
                //                           "Otp Resend successfully",
                //                         );
                //                       }
                //                     });
                //               },
                //         text: "Resend code",
                //         style: TextFontStyle.headline14w400c3D4040sfPro
                //             .copyWith(decoration: TextDecoration.underline),
                //       ),
                //     ],
                //   ),
                // ),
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
                                      otpType: 'otp_verify',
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
                    verifyForgetPassOtpRx
                        .verifyOtp(
                          email: widget.email,
                          otp: _otpverifyController.text,
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            NavigationService.navigateToWithArgs(
                              Routes.resetPasswordScreen,
                              {
                                'email': widget.email,
                                'otp': _otpverifyController.text,
                              },
                            );
                          }
                        });
                  },
                  btnName: "Continue",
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
