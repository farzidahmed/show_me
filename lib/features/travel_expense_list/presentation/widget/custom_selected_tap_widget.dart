import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSelectedTapWidget extends StatelessWidget {
  final Color bg;
  final Color borderColor;
  final String titile;
  final Color textColor;
  final VoidCallback onTap;
  const CustomSelectedTapWidget({
    super.key,
    required this.bg,
    required this.borderColor,
    required this.titile,
    required this.onTap,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          titile,
          style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
            color: textColor,
            fontSize: 13.sp,
          ),
        ),
      ),
    );
  }
}
