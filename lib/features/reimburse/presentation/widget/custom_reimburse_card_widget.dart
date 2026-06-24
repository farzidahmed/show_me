import 'dart:developer';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReimburseCard extends StatelessWidget {
  final String imageUrl;
  final String textPrefix; // e.g. "You owe"
  // final String personName; // e.g. "Clara"
  // final String amount; // e.g. "$150.00"
  final String buttonText;
  final VoidCallback? onPressed;

  const ReimburseCard({
    super.key,
    required this.imageUrl,
    required this.textPrefix,
    // required this.personName,
    // required this.amount,
    this.buttonText = "Reimburse",
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          
          Padding(
            padding: EdgeInsets.only(bottom: 28.h), // button এর অর্ধেক height
            child: Container(
              width: 280.w,
              padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 56.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColor.cFFFFFF,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x1E2C3E50),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                children: [
                  CustomNetworkImage(
                    borderRadius: 100.r,
                    width: 48.h,
                    height: 48.h,
                    urls: imageUrl,
                  ),
                  UIHelper.verticalSpaceMedium,
                  Center(
                    child: Text(
                      textAlign: TextAlign.center,
                      textPrefix,
                      style: TextFontStyle.headline20w600c1A1A1AsfPro.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColor.c353535,
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                ],
              ),
            ),
          ),

          // Button টা Card এর bottom এ বসবে
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: onPressed,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 32.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.c2C3E50,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Text(
                    buttonText,
                    style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                      color: AppColor.cFFFFFF,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
