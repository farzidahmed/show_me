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
  final String travelNotes;
  final String iconPath;
  final String destination;

  const CustomFlightCard({
    super.key,

    required this.date,
    required this.timeRange,
    required this.airportName,
    required this.confirmationCode,
    required this.bookingType,
    required this.iconPath,
    required this.travelNotes,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: AppColor.cE2E5F0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✈️ Airline name + flight number
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.start,
          //   spacing: 4.w,
          //   children: [
          //     // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          //     if (iconPath.isNotEmpty)
          //       iconPath.startsWith('http')
          //           ? SvgPicture.network(
          //             iconPath,
          //             width: 16.w,
          //             color: AppColor.cA0A4B8,
          //           )
          //           : SvgPicture.asset(iconPath, width: 16.w),
          //     Flexible(
          //       child: Text(
          //         bookingType,
          //         // style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
          //         //   color: AppColor.c1A1A1A,
          //         // ),
          //         style: TextFontStyle.headline20w600c1A1A1AsfPro,
          //       ),
          //     ),
          //   ],
          // ),

          // UIHelper.verticalSpaceMediumLarge,

          // 🕓 Date & time
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4.w,

            children: [
              SvgPicture.asset(Assets.icons.tablerClock, width: 16.w),
              Expanded(
                child: Column(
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
              ),
            ],
          ),

          if (airportName.isNotEmpty) ...[
            UIHelper.verticalSpaceMedium,
            // 📍 Airport name
            Row(
              spacing: 4.w,
              children: [
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                SvgPicture.asset(Assets.icons.tablerMapPin, width: 16.w),
                Flexible(
                  child: Text(
                    airportName,
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                ),
              ],
            ),
          ] else ...[
            const SizedBox(),
          ],

          // 🔢 Confirmation Code
          if (confirmationCode.isNotEmpty) ...[
            UIHelper.verticalSpaceMedium,
            Row(
              // spacing: .w,
              children: [
                Text(
                  "Confirmation Number: ",
                  style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                Text(
                  confirmationCode,
                  style: TextFontStyle.headline14w500c1A1A1AsfPro,
                ),
              ],
            ),
          ] else ...[
            const SizedBox(),
          ],
          // if (destination.isNotEmpty) ...[
          //   UIHelper.verticalSpaceMedium,
          //   Row(
          //     // spacing: .w,
          //     children: [
          //       Text(
          //         "Destination: ",
          //         style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
          //           color: AppColor.c6C757D,
          //         ),
          //       ),
          //       Text(
          //         destination,
          //         style: TextFontStyle.headline14w500c1A1A1AsfPro,
          //       ),
          //     ],
          //   ),
          // ] else ...[
          //   const SizedBox(),
          // ],

          // 📝 Travel Notes
          if (travelNotes.isNotEmpty) ...[
            UIHelper.verticalSpaceMedium,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              // spacing: 4.w,
              children: [
                Text(
                  "Travel Notes: ",
                  style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                Flexible(
                  child: Text(
                    travelNotes,
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                ),
              ],
            ),
          ] else ...[
            const SizedBox(),
          ],
        ],
      ),
    );
  }
}
