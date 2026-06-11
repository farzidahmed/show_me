import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:claradonaldson_app/providers/reset_pass_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String otp;
  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passWordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passWordController.dispose();
    _confirmPasswordController.dispose();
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
                    "Enter New Password",
                    style: TextFontStyle.headline32w600CFFFFFFsfPro,
                  ),
                ),
                UIHelper.verticalSpace(80.h),

                Consumer<ResetPassProvider>(
                  builder: (context, provider, child) {
                    return CustomFormField(
                      controller: _passWordController,
                      isPass: true,
                      isObsecure: provider.resetPass,
                      fillColor: AppColor.cFFFFFF,
                      hintText: "Password",
                      textInputAction: TextInputAction.done,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          provider.toggleResetPassword();
                        },
                        child: Padding(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          padding: EdgeInsets.all(16.sp),
                          child: SvgPicture.asset(
                            provider.resetPass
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Consumer<ResetPassProvider>(
                  builder: (context, provider, child) {
                    return CustomFormField(
                      controller: _confirmPasswordController,
                      isPass: true,
                      isObsecure: provider.resetConfirmPass,
                      fillColor: AppColor.cFFFFFF,
                      hintText: "Confirm Password",
                      textInputAction: TextInputAction.done,
                      suffixIcon: GestureDetector(
                        onTap: () {
                          provider.toggleResetConfirm();
                        },
                        child: Padding(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          padding: EdgeInsets.all(16.sp),
                          child: SvgPicture.asset(
                            provider.resetConfirmPass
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
                        } else if (value != _passWordController.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    );
                  },
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceExtraLarge,

                CustomButton(
                  onTap: () {
                    resetPasswordRx
                        .resetPassword(
                          email: widget.email,
                          otp: widget.otp,
                          password: _passWordController.text,
                          confirmPassword: _confirmPasswordController.text,
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            ToastUtil.showShortToast(
                              "Reset password succesfully",
                            );
                            NavigationService.navigateToReplacementUntil(
                              Routes.loginScreen,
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
