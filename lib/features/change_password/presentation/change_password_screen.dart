import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:claradonaldson_app/providers/change_pass_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _confirmPasswordController = TextEditingController();
  final _oldPasswordController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final _confirmPassFocus = FocusNode();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => NavigationService.goBack,
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceMedium,
            Text(
              "Change Password",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: Padding(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              UIHelper.verticalSpaceSemiLarge,
              Consumer<ChangePassProvider>(
                builder: (context, provider, child) {
                  return CustomFormField(
                    isObsecure: provider.oldPass,
                    isPass: true,
                    controller: _oldPasswordController,
                    borderRadius: 12.r,
                    hintText: "Old Password",
                    // inputType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: SvgPicture.asset(Assets.icons.lockIcons),
                    suffixIcon: Padding(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      padding: EdgeInsets.all(8.sp),
                      child: GestureDetector(
                        onTap: () => provider.toggleOldPassword(),
                        child: SvgPicture.asset(
                          provider.oldPass
                              ? Assets.icons.hideEyeIcons
                              : Assets.icons.openEyeIcons,
                          width: 24.w,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  );
                },
              ),
              UIHelper.verticalSpaceMedium,
              Consumer<ChangePassProvider>(
                builder: (context, provider, child) {
                  return CustomFormField(
                    isObsecure: provider.isCurrenPass,
                    isPass: true,
                    controller: _passwordController,
                    borderRadius: 12.r,
                    hintText: "New Password",
                    // inputType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: SvgPicture.asset(Assets.icons.lockIcons),
                    suffixIcon: Padding(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      padding: EdgeInsets.all(8.sp),
                      child: GestureDetector(
                        onTap: () => provider.toggleCurrentPassword(),
                        child: SvgPicture.asset(
                          provider.isCurrenPass
                              ? Assets.icons.hideEyeIcons
                              : Assets.icons.openEyeIcons,
                          width: 24.w,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  );
                },
              ),
              UIHelper.verticalSpaceMedium,
              Consumer<ChangePassProvider>(
                builder: (context, provider, child) {
                  return CustomFormField(
                    focusNode: _confirmPassFocus,
                    isObsecure: provider.changePass,
                    isPass: true,
                    controller: _confirmPasswordController,
                    borderRadius: 12.r,
                    hintText: "New Password",
                    textInputAction: TextInputAction.done,
                    prefixIcon: SvgPicture.asset(Assets.icons.lockIcons),
                    suffixIcon: Padding(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      padding: EdgeInsets.all(8.sp),
                      child: GestureDetector(
                        onTap: () => provider.toggleChangePassword(),
                        child: SvgPicture.asset(
                          provider.changePass
                              ? Assets.icons.hideEyeIcons
                              : Assets.icons.openEyeIcons,
                          width: 24.w,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      } else if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  );
                },
              ),
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              UIHelper.verticalSpaceSemiLarge,
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    changePassRx
                        .changePass(
                          oldPass: _oldPasswordController.text.trim(),
                          newPass: _passwordController.text.trim(),
                          confirmPass: _confirmPasswordController.text.trim(),
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            ToastUtil.showLongToast(
                              "Password changed successfully",
                            );
                            NavigationService.goBack();
                          }
                        });
                  }
                },
                btnName: "Save",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
