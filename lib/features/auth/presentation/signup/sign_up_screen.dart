import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_white_button_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/providers/sign_up_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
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
                    "Sign Up",
                    style: TextFontStyle.headline32w600CFFFFFFsfPro,
                  ),
                ),
                UIHelper.verticalSpace(144.h),
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  hintText: "Full name",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  hintText: "Phone number",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Phone number is required';
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(16.h),
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  hintText: "Email address",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    } else if (!RegExp(
                      r'^[^@]+@[^@]+\.[^@]+',
                    ).hasMatch(value)) {
                      return "The email address you entered isn't connected to an account.";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(20.h),
                Consumer<SignUpProvider>(
                  builder: (context, provider, child) {
                    return CustomFormField(
                      isPass: true,
                      isObsecure: provider.newPass,
                      fillColor: AppColor.cFFFFFF,
                      hintText: "Password",
                      textInputAction: TextInputAction.done,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          provider.toggleNewPassword();
                        },
                        child: Padding(
                          padding: EdgeInsets.all(12.sp),
                          child: SvgPicture.asset(
                            provider.newPass
                                ? Assets.icons.eyeClose
                                : Assets.icons.eyeClose,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is required';
                        } else if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    );
                  },
                ),
                UIHelper.verticalSpace(20.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: isChecked,
                      onChanged: (val) {
                        setState(() {
                          isChecked = val!;
                        });
                      },
                      side: const BorderSide(color: Colors.black),
                      activeColor: Colors.black,
                      checkColor: Colors.white,
                    ),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
                        child: RichText(
                          text: TextSpan(
                            text:
                                "By registering, I confirm that I accept ShowMe’s ",
                            style: TextFontStyle.headline14w400c3D4040sfPro,

                            children: [
                              TextSpan(
                                recognizer:
                                    TapGestureRecognizer()
                                      ..onTap = () {
                                        // NavigationService.navigateTo(
                                        //   Routes.termsAndConditionScreen,
                                        // );
                                      },
                                text: "Terms & Conditions",
                                style: TextFontStyle.headline14w400c3D4040sfPro
                                    .copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                              ),
                              TextSpan(
                                text: " and  ",

                                style: TextFontStyle.headline14w400c3D4040sfPro,
                              ),
                              TextSpan(
                                recognizer:
                                    TapGestureRecognizer()
                                      ..onTap = () {
                                        // NavigationService.navigateTo(
                                        //   Routes.privecyPolicyScreeen,
                                        // );
                                      },
                                text: "Privacy Policy",
                                style: TextFontStyle.headline14w400c3D4040sfPro
                                    .copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(40.h),
                CustomButton(
                  onTap: () {
                    NavigationService.navigateToWithArgs(
                      Routes.userVerifyScreen,
                      {'email': _emailController.text},
                    );
                  },
                  btnName: "Sign up",
                  borderRadius: 100.r,
                ),
                UIHelper.verticalSpace(16.h),

                CustomWhiteButtonWIdget(onTap: () {}),

                UIHelper.verticalSpace(60.h),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don’t have an account?",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c6C757D,
                      ),
                      children: [
                        TextSpan(
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  NavigationService.goBack;
                                },
                          text: "  Log in",
                          style: TextFontStyle.headline16w400c52595FsfPro
                              .copyWith(color: AppColor.c60AEE1),
                        ),
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpace(30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
