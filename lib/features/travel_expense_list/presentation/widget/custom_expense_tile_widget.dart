import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';

class CustomExpanse extends StatelessWidget {
  final String title;
  final String amount;
  final String subtitle;
  final String iconPath;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;

  const CustomExpanse({
    super.key,
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.iconPath,

    this.onTap,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColor.cE2E5F0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(8.sp),
              decoration: BoxDecoration(
                color: AppColor.cE0F2FE,
                borderRadius: BorderRadius.circular(8.r),
              ),
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child:
                  iconPath.startsWith('http')
                      ? SvgPicture.network(iconPath, width: 16.w)
                      : SvgPicture.asset(iconPath, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceMedium,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          style: TextFontStyle.headline16w500C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (onEdit != null)
                        GestureDetector(
                          onTap: onEdit,
                          child: SvgPicture.asset(
                            Assets.icons.editIcon4,
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            height: 16.h,
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            width: 16.w,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    amount,
                    style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextFontStyle.headline14w500c1A1A1AsfPro.copyWith(
                      fontWeight: FontWeight.w200,
                      color: AppColor.c6C757D,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
