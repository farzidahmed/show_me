import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomFlightCard extends StatelessWidget {
  final String bookingType;
  final String date;
  final String timeRange;
  final String airportName;
  final String confirmationCode;

  const CustomFlightCard({
    super.key,

    required this.date,
    required this.timeRange,
    required this.airportName,
    required this.confirmationCode,
    required this.bookingType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: AppColor.cE2E5F0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✈️ Airline name + flight number
          Row(
            spacing: 4.w,
            children: [
              SvgPicture.asset(Assets.icons.bimanIcon, width: 29.w),
              Flexible(
                child: Text(
                  bookingType,
                  style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(24.h),

          // 🕓 Date & time
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6.w,

            children: [
              SvgPicture.asset(Assets.icons.tablerClock, width: 16.w),
              Column(
                spacing: 6.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  Text(
                    timeRange,
                    style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                ],
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          // 📍 Airport name
          Row(
            spacing: 4.w,
            children: [
              SvgPicture.asset(Assets.icons.tablerMapPin, width: 14.w),
              Flexible(
                child: Text(
                  airportName,
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          // 🔢 Confirmation Code
          Row(
            spacing: 4.w,
            children: [
              Text(
                "Confirmation: ",
                style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                  color: AppColor.c6C757D,
                ),
              ),
              Text(
                confirmationCode,
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
