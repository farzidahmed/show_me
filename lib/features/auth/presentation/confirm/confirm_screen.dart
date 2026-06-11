import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ConfirmScreen extends StatefulWidget {
  final String nameText;
  const ConfirmScreen({super.key, required this.nameText});

  @override
  State<ConfirmScreen> createState() => _ConfirmScreenState();
}

class _ConfirmScreenState extends State<ConfirmScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: SvgPicture.asset(Assets.icons.confirmIcon)),
            UIHelper.verticalSpaceMediumLarge,
            Text(
              "Hello ${widget.nameText}!",
              style: TextFontStyle.headline18w600c1A1A1AsfPro,
            ),
            // UIHelper.verticalSpace(4.h),
            // Text(
            //   "Wellcome to ShowMeApp",
            //   style: TextFontStyle.headline18w600c1A1A1AsfPro,
            // ),
            UIHelper.verticalSpaceSmall,
            Text(
              "You’re all set!",
              style: TextFontStyle.headline16w600C9A9A9AsfPro,
            ),
            UIHelper.verticalSpace(40.h),
            CustomButton(
              onTap: () {
                NavigationService.navigateToReplacementUntil(
                  Routes.navigationScreen,
                );
              },
              btnName: "Get Started",
              borderRadius: 100.r,
            ),
          ],
        ),
      ),
    );
  }
}
