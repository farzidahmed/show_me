import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/colors.gen.dart';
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
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIHelper.verticalSpace(24.h),

                Center(
                  child: Text(
                    "Check your email",
                    style: TextFontStyle.headline32w600CFFFFFFsfPro,
                  ),
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  "We’ve sent a 6-digit verification code to your email address. Enter it below to continue",
                  style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                    color: AppColor.c3D4040,
                  ),
                ),
                UIHelper.verticalSpace(50.h),
                Pinput(
                  isCursorAnimationEnabled: true,
                  controller: _otpverifyController,
                  separatorBuilder: (index) => SizedBox(width: 10.w),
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
                        margin: EdgeInsets.only(bottom: 20.h),
                        width: 16.w,
                        height: 2.h,
                        color: AppColor.cFFFFFF,
                      ),
                    ],
                  ),
                  defaultPinTheme: PinTheme(
                    width: 47.w,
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
                    width: 47.w,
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
                    width: 47.w,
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
                    width: 47.w,
                    height: 56.h,
                    textStyle: TextStyle(fontSize: 24.sp, color: Colors.red),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red, width: 1.w),
                    ),
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                // Text(
                //   "Didn’t receive it? Check your spam folder or resend the code",
                //   style: TextFontStyle.headline14w400c3D4040sfPro,
                // ),
                RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    text:
                        "Didn’t receive it? Check your spam folder or resend the code ",
                    style: TextFontStyle.headline14w400c3D4040sfPro,
                    children: [
                      TextSpan(
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () {
                                // NavigationService.navigateTo(
                                //   Routes.termdAndConditionScreen,
                                // );
                                resendRx
                                    .resendOtp(
                                      email: widget.email,
                                      otpType: _otpverifyController.text,
                                    )
                                    .waitingForSucess()
                                    .then((success) {
                                      if (success) {
                                        ToastUtil.showLongToast(
                                          "Otp Resend successfully",
                                        );
                                      }
                                    });
                              },
                        text: "Resend code",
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
                UIHelper.verticalSpace(16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
