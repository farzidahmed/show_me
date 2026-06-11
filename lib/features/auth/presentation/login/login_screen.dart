import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_white_button_widget.dart';
import 'package:claradonaldson_app/common/requir_text_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/auth_service.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:claradonaldson_app/providers/auth_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColor.cF9FAFB,
        body: SafeArea(
          child: SingleChildScrollView(
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIHelper.verticalSpace(40.h),

                  Center(
                    child: Text(
                      "Log In",
                      style: TextFontStyle.headline32w600CFFFFFFsfPro,
                    ),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpace(128.h),
                  RequirTextWidget(text: "Email Address"),
                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    controller: _emailController,
                    fillColor: AppColor.cFFFFFF,
                    hintText: "Email Address ",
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
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  RequirTextWidget(text: "Password"),
                  UIHelper.verticalSpaceSmall,
                  Consumer<AuthProvider>(
                    builder: (context, provider, child) {
                      return CustomFormField(
                        controller: _passwordController,
                        isPass: true,
                        isObsecure: provider.isPassVisible,
                        fillColor: AppColor.cFFFFFF,
                        hintText: "Password",
                        textInputAction: TextInputAction.done,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            provider.togglePassword();
                          },
                          child: Padding(
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            padding: EdgeInsets.all(16.sp),
                            child: SvgPicture.asset(
                              provider.isPassVisible
                                  ? Assets.icons.hideEyeIcons
                                  : Assets.icons.openEyeIcons,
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
                  UIHelper.verticalSpaceMedium,
                  GestureDetector(
                    onTap: () {
                      NavigationService.navigateTo(Routes.forgetPasswordScreen);
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password?",
                        style: TextFontStyle.headline16w500C9A9A9AsfPro,
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(80.h),
                  _isLoading
                      ? Center(child: CircularProgressIndicator())
                      : CustomButton(
                        onTap: () {
                          _handleLogin();
                        },
                        btnName: "Log In",
                        borderRadius: 100.r,
                      ),
                  UIHelper.verticalSpaceMedium,

                  CustomWhiteButtonWIdget(
                    onTap: () {
                      _authService.signInWithGoogle();
                      // SocialLoginHelper.instance.signInWithGoogle(context);
                    },
                    text: 'Or Log In with',
                  ),

                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceExtraLarge,
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "Don’t have an account? ",
                        style: TextFontStyle.headline16w400c52595FsfPro
                            .copyWith(color: AppColor.c6C757D),
                        children: [
                          TextSpan(
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    NavigationService.navigateTo(
                                      Routes.signupScreen,
                                    );
                                  },
                            text: "Sign Up",
                            style: TextFontStyle.headline16w500C9A9A9AsfPro
                                .copyWith(color: AppColor.c60AEE1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final success = await loginRx.login(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (success && mounted) {
        ToastUtil.showLongToast("Login Success");
        NavigationService.navigateToReplacementUntil(Routes.navigationScreen);
      }
      // else {
      //   NavigationService.navigateToWithArgs(Routes.userVerifyScreen, {
      //     'email': _emailController.text,
      //     'name': '',
      //   });
      // }
    } catch (e) {
      debugPrint('Login error: $e');
      ToastUtil.showLongToast("Login failed. Try again.");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false; // 🔥 VERY IMPORTANT
        });
      }
    }
  }
}
