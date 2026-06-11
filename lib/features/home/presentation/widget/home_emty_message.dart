import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HomeEmtyMessageWidget extends StatelessWidget {
  const HomeEmtyMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        UIHelper.verticalSpace(72.h),
        SvgPicture.asset(Assets.icons.plan, height: 88.h, width: 88.h),

        UIHelper.verticalSpaceSmall,
        Text(
          "No Trip",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
            fontWeight: FontWeight.w500,
          ),
        ),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        UIHelper.verticalSpaceSmall,
        Text(
          "Tap the button below to plan",
          style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
        Text(
          "your next trip",
          style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        UIHelper.verticalSpaceExtraLarge,
        CustomButton(
          borderRadius: 14.r,
          onTap: () {
            showAddtripDialog(context: context);
          },
          btnName: "New Trip",
        ),
      ],
    );
  }
}
