// ignore: must_be_immutable
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class CustomTagWidget extends StatelessWidget {
  String? text;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final VoidCallback onTap;
  bool? isImg;
  final double? vertivcal;
  final double? horizontal;

  CustomTagWidget({
    super.key,
    this.text,
    this.backgroundColor = AppColor.c2C3E50,
    this.textColor = AppColor.cFFFFFF,
    this.padding,
    this.borderRadius,
    required this.onTap,
    required this.borderColor,
    this.isImg = false,
    this.vertivcal,
    this.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            padding ??
            EdgeInsets.symmetric(
              vertical: vertivcal ?? 10.h,
              horizontal: horizontal ?? 18.w,
            ),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 4,
              offset: Offset(0, 0),
              spreadRadius: 0,
            ),
          ],
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(borderRadius ?? 14.r),
        ),
        child:
            isImg == true
                ? SvgPicture.asset(Assets.icons.chatMsgIcon)
                : Text(
                  text!,
                  style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                    color: textColor,
                  ),
                ),
      ),
    );
  }
}
