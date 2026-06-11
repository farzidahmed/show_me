import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTravelExpenseTIleWidget extends StatelessWidget {
  final String title;
  final String dateRange;
  final String participants;
  final String peopleIconPath;
  final String editIconPath;
  final VoidCallback? onEdit;
  final VoidCallback? onTap;
  final bool? isEdit;
  const CustomTravelExpenseTIleWidget({
    super.key,
    required this.title,
    required this.dateRange,
    required this.participants,
    required this.peopleIconPath,
    required this.editIconPath,
    this.onEdit,
    this.onTap,
    this.isEdit,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColor.cE2E5F0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.h,
                children: [
                  Text(
                    title,
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  Text(
                    dateRange,
                    style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                  Row(
                    spacing: 4.w,
                    children: [
                      SvgPicture.asset(
                        peopleIconPath,
                        height: 16.h,
                        width: 16.w,
                      ),
                      Expanded(
                        child: Text(
                          participants,
                          style: TextFontStyle.headline14w400c3D4040sfPro
                              .copyWith(color: AppColor.c6C757D),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isEdit == true)
              GestureDetector(
                onTap: onEdit,
                child: SvgPicture.asset(
                  editIconPath,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  height: 16.h,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  width: 16.w,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
