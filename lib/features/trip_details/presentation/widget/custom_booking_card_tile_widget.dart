import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';

class CustomBookingCardTileWidget extends StatelessWidget {
  final String title;
  final String time;
  final String confirmation;
  final String iconPath;
  final Color iconBgColor;
  final Color borderColor;
  final VoidCallback onTap;

  const CustomBookingCardTileWidget({
    super.key,
    required this.title,
    required this.time,
    required this.confirmation,
    required this.iconPath,
    this.iconBgColor = AppColor.cE0F2FE,
    this.borderColor = AppColor.cE9EBF3,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        margin: EdgeInsets.only(bottom: 16.h),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(4.sp),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.network(iconPath, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceSmall,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                Row(
                  children: [
                    SvgPicture.asset(Assets.icons.tablerClock, width: 16.w),
                    SizedBox(width: 4.w),
                    Text(
                      time,
                      style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                        color: AppColor.c6C757D,
                      ),
                    ),
                  ],
                ),
                // DESIGN DOC FIX — Issue #10 (booking card tile):
                // Previously the Confirmation row always rendered, even when
                // the value was null/empty — showing an empty line or "null".
                // Per spec, the row is hidden entirely when confirmation is absent.
                if (confirmation.isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    confirmation,
                    style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
