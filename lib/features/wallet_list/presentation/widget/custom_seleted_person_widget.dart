import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSeletedPersonWidget extends StatelessWidget {
  final String title;
  final String charecter;
  final Color bg;
  final Color borderColor;
  final Color textStyleColor;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  const CustomSeletedPersonWidget({
    super.key,
    required this.title,
    required this.bg,
    required this.borderColor,
    required this.textStyleColor,
    required this.charecter,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          color: bg,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Row(
          spacing: 12.w,
          children: [
            Container(
              padding: EdgeInsets.all(11.h),
              decoration: BoxDecoration(
                color: AppColor.c0D9488,
                shape: BoxShape.circle,
              ),
              child: Text(
                charecter,
                style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                  color: AppColor.cFFFFFF,
                ),
              ),
            ),

            Text(
              title,
              style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                color: textStyleColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
