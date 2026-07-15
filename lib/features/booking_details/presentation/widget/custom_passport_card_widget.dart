import 'package:claradonaldson_app/common/custom_container_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PassportCardWidget extends StatelessWidget {
  final String country;
  final String number;
  final String expiryDate;
  final String status;
  final String iconPath;
  final Color? statusColor;
  final String tile;

  const PassportCardWidget({
    super.key,
    required this.country,
    required this.number,
    required this.expiryDate,
    required this.status,
    required this.iconPath,
    this.statusColor,
    required this.tile,
  });

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Row(
        spacing: 10.w,
        children: [
          Container(
            padding: EdgeInsets.all(8.sp),
            decoration: BoxDecoration(
              color: AppColor.cF0F9FF,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColor.cBAE6FD),
            ),
            child:
                iconPath.startsWith('http')
                    ? SvgPicture.network(
                      iconPath,
                      width: 16.w,
                      //  color: AppColor.cA0A4B8,
                    )
                    : SvgPicture.asset(iconPath, width: 16.w),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      tile,
                      style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),

                    Text(
                      status,
                      style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                        color: statusColor ?? AppColor.c2ECC71,
                      ),
                    ),
                  ],
                ),
                if (number.isNotEmpty)
                  RichText(
                    text: TextSpan(
                      text: 'Number: ',
                      style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
                        color: AppColor.c6C757D,
                      ),
                      children: [
                        TextSpan(
                          text: number,
                          style: TextFontStyle.headline14w400c3D4040sfPro
                              .copyWith(color: AppColor.c6C757D),
                        ),
                      ],
                    ),
                  ),
                if (number.isNotEmpty)
                  Row(
                    spacing: 4.w,
                    children: [
                      SvgPicture.asset(Assets.icons.tablerMapPin, width: 16.w),
                      Text(
                        country,
                        style: TextFontStyle.headline14w400c3D4040sfPro
                            .copyWith(color: AppColor.c6C757D),
                      ),
                    ],
                  ),
                if (number.isNotEmpty)
                  Row(
                    spacing: 4.w,
                    children: [
                      SvgPicture.asset(Assets.icons.tablerClock, width: 16.w),
                      Expanded(
                        child: Text(
                          "Expires $expiryDate",
                          style: TextFontStyle.headline14w400c3D4040sfPro
                              .copyWith(color: AppColor.c6C757D),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
