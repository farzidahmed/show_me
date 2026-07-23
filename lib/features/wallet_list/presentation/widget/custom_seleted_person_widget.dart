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
  final bool? isCloseIcon;
  final VoidCallback? closeTap;
  final VoidCallback? editTap;
  const CustomSeletedPersonWidget({
    super.key,
    required this.title,
    required this.bg,
    required this.borderColor,
    required this.textStyleColor,
    required this.charecter,
    required this.onTap,
    required this.onLongPress,
    this.isCloseIcon,
    this.closeTap,
    this.editTap,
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
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisSize:
              isCloseIcon == true ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment:
              isCloseIcon == true
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 8.w,
          children: [
            Container(
              width: 32.r,
              height: 32.r,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColor.c0D9488,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  charecter.toUpperCase(),
                  style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                    color: AppColor.cFFFFFF,
                    height: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            if (isCloseIcon == true)
              Expanded(
                child: Text(
                  title,
                  style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                    color: textStyleColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            else
              Flexible(
                child: Text(
                  title,
                  style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                    color: textStyleColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            isCloseIcon == true
                ? Column(
                  spacing: 6.h,
                  children: [
                    GestureDetector(
                      onTap: closeTap,
                      child: Icon(
                        Icons.close,
                        size: 20.sp,
                        color: Colors.redAccent,
                      ),
                    ),
                    GestureDetector(
                      onTap: editTap,
                      child: Icon(Icons.edit, size: 20.sp, color: Colors.black),
                    ),
                  ],
                )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
