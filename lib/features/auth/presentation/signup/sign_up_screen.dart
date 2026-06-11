import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_white_button_widget.dart';
import 'package:claradonaldson_app/common/requir_text_widget.dart';
import 'package:claradonaldson_app/constants/app_spacing.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/auth_service.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:claradonaldson_app/providers/sign_up_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();

  bool isChecked = false;
  bool isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            // Replaced 20.w with AppSpacing.lg.w (24.w) to adhere to 8pt grid
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lgW.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(AppSpacing.lgH.h),
                  Center(
                    child: Text(
                      "Sign Up",
                      style: TextFontStyle.headline32w600CFFFFFFsfPro,
                    ),
                  ),
                  UIHelper.verticalSpace(
                    100.h,
                  ), // Keeping custom massive space as is
                  RequirTextWidget(text: "Full Name"),
                  UIHelper.verticalSpace(AppSpacing.smSp.h),
                  // Full Name
                  CustomFormField(
                    controller: _nameController,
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
                  UIHelper.verticalSpace(AppSpacing.mdH.h),
                  RequirTextWidget(text: "Email Address"),
                  UIHelper.verticalSpace(AppSpacing.smSp.h),
                  CustomFormField(
                    controller: _emailController,
                    fillColor: AppColor.cFFFFFF,
                    hintText: "Email address",
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      } else if (!RegExp(
                        r'^[^@]+@[^@]+\.[^@]+',
                      ).hasMatch(value)) {
                        return "Please enter a valid email";
                      }
                      return null;
                    },
                  ),
                  UIHelper.verticalSpace(AppSpacing.mdH.h),
                  RequirTextWidget(text: "Phone Number"),
                  UIHelper.verticalSpace(AppSpacing.smH.h),
                  // Phone Number
                  CustomFormField(
                    inputType: TextInputType.number,

                    controller: _phoneController,
                    fillColor: AppColor.cFFFFFF,
                    hintText: "Phone number",
                    textInputAction: TextInputAction.next,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Phone number is required';
                      }
                      return null;
                    },
                  ),

                  // Email
                  UIHelper.verticalSpace(
                    AppSpacing.lgH.h,
                  ), // Rounded 20 to 24 (lg)
                  RequirTextWidget(text: "Password"),
                  UIHelper.verticalSpace(AppSpacing.smH.h),
                  // Password
                  Consumer<SignUpProvider>(
                    builder: (context, provider, child) {
                      return CustomFormField(
                        controller: _passwordController,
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
                            padding: EdgeInsets.all(
                              AppSpacing.mdSp.sp,
                            ), // Rounded 12 to 16 (md)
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
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      );
                    },
                  ),

                  // The rest of your UI (Checkbox, Buttons, RichText)
                  UIHelper.verticalSpace(
                    AppSpacing.lgH.h,
                  ), // Rounded 20 to 24 (lg)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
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
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              text:
                                  "By registering, I confirm that I accept ShowMe’s ",
                              style: TextFontStyle.headline14w400c3D4040sfPro,
                              children: [
                                TextSpan(
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          NavigationService.navigateTo(
                                            Routes.termdAndConditionScreen,
                                          );
                                        },
                                  text: "Terms & Conditions",
                                  style: TextFontStyle
                                      .headline14w400c3D4040sfPro
                                      .copyWith(
                                        decoration: TextDecoration.underline,
                                      ),
                                ),
                                TextSpan(
                                  text: " and",
                                  style:
                                      TextFontStyle.headline14w400c3D4040sfPro,
                                ),
                                TextSpan(
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () {
                                          NavigationService.navigateTo(
                                            Routes.privecyPolicyScreen,
                                          );
                                        },
                                  text: " Privacy Policy.",
                                  style: TextFontStyle
                                      .headline14w400c3D4040sfPro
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
                  UIHelper.verticalSpace(AppSpacing.xsH.h),

                  CustomButton(
                    onTap: () {
                      if (isChecked) {
                        if (_formKey.currentState!.validate()) {
                          if (!isLoading) {
                            setState(() {
                              isLoading = true;
                            });
                            signupRx
                                .signup(
                                  name: _nameController.text,
                                  email: _emailController.text,
                                  phone: _phoneController.text.toString(),
                                  password: _passwordController.text,
                                )
                                .waitingForSucess()
                                .then((success) {
                                  if (mounted) {
                                    setState(() {
                                      isLoading = false;
                                    });
                                  }
                                  if (success) {
                                    NavigationService.navigateToWithArgs(
                                      Routes.userVerifyScreen,
                                      {
                                        'email': _emailController.text,
                                        'name': _nameController.text,
                                      },
                                    );
                                  }
                                });
                          }
                        }
                      } else {
                        ToastUtil.showLongToast(
                          "Please accept terms & conditions",
                        );
                      }
                    },
                    btnName: isLoading ? "Sign Up...." : "Sign Up",
                    borderRadius: 100.r,
                  ),
                  UIHelper.verticalSpace(AppSpacing.mdH.h),
                  CustomWhiteButtonWIdget(
                    onTap: () {
                      _authService.signInWithGoogle();
                      // SocialLoginHelper.instance.signInWithGoogle(context);
                    },
                    text: "Or Sign Up with",
                  ),
                  UIHelper.verticalSpace(60.h),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account?",
                        style: TextFontStyle.headline16w400c52595FsfPro
                            .copyWith(color: AppColor.c6C757D),
                        children: [
                          TextSpan(
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    NavigationService.goBack;
                                  },
                            text: " Log In",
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
      ),
    );
  }
}
