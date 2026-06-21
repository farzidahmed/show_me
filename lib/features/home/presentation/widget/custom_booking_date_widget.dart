
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBookingDateWidget extends StatelessWidget {
  final String day;
  final String date;
  final Color? borderColor;
  final Color? bgColor;
  final VoidCallback? onTap;
  final TextStyle? textStyle;
  const CustomBookingDateWidget({
    super.key,
    required this.day,
    required this.date,
    required this.borderColor,
    required this.bgColor,
    required this.textStyle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        margin: EdgeInsets.only(right: 16.w),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        width: 48.w,
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: bgColor ?? AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: borderColor ?? AppColor.cDFE2F0),
        ),
        child: Column(
          spacing: 4.h,
          children: [
            Text(
              day,
              style: textStyle ?? TextFontStyle.headline14w500c1A1A1AsfPro,
            ),
            Text(
              date,
              style: textStyle ?? TextFontStyle.headline14w500c1A1A1AsfPro,
            ),
          ],
        ),
      ),
    );
  }
}
