import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTripCardWidget extends StatelessWidget {
  final String title;
  final String location;
  final String dateRange;
  final String imageUrl;
  final String? statusLabel;
  final Color? statusBgColor;
  final Color? statusTextColor;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  const CustomTripCardWidget({
    super.key,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.imageUrl,
    this.statusLabel,
    this.statusBgColor,
    this.statusTextColor,
    this.margin,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        margin: margin ?? EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.cE2E5F0),
          boxShadow: [
            BoxShadow(
              color: const Color(0x0A001C52),
              blurRadius: 4,
              offset: const Offset(0, 0),
              spreadRadius: 0,
            ),
          ],
          borderRadius: BorderRadius.circular(14.h),
          color: AppColor.cFFFFFF,
        ),
        child: Row(
          spacing: 8.w,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child:
                  imageUrl.isEmpty
                      ? Container(
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        padding: EdgeInsets.all(16.sp),
                        decoration: const BoxDecoration(
                          color: AppColor.cEEF1F5,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          Assets.icons.albumsIcon2,
                          width: 16.w,
                        ),
                      )
                      : CustomNetworkImage(urls: imageUrl),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextFontStyle.headline16w500C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (statusLabel != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.h,
                            horizontal: 8.w,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: statusBgColor ?? AppColor.cEBF0F5,
                          ),
                          child: Text(
                            statusLabel!,
                            style: TextFontStyle.headline12w300cA0A4B8sfPro
                                .copyWith(
                                  color: statusTextColor ?? AppColor.c637381,
                                ),
                          ),
                        ),
                    ],
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    location,
                    style: TextFontStyle.headline12w300cA0A4B8sfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpaceSmall,
                  Text(
                    dateRange,
                    style: TextFontStyle.headline12w300cA0A4B8sfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
