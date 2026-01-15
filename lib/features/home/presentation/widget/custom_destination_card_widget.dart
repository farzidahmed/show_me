import 'dart:developer';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDestinationCard extends StatelessWidget {
  final String title;
  final String location;
  final String dateRange;
  final String imageUrl;
  final String? statusLabel;
  final Color? statusBgColor;
  // final List<String>? participantImages;
  final VoidCallback? onTap;

  final Datum? data;

  const CustomDestinationCard({
    super.key,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.imageUrl,
    this.statusLabel,
    this.statusBgColor,
    //  this.participantImages,
    this.onTap,
    this.data,
  });

  @override
  Widget build(BuildContext context) {
    // final images =
    //     participantImages ??
    //     data?.members
    //         ?.where(
    //           (member) => member.image != null && member.image!.isNotEmpty,
    //         )
    //         .map((member) => member.image!)
    //         .toList() ??
    //     [];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 320.w,
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0x142C3E50),
              blurRadius: 4,
              offset: const Offset(0, 1),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14.r),
                topRight: Radius.circular(14.r),
              ),
              child: CustomNetworkImage(
                width: double.infinity,
                height: 180.h,
                urls: imageUrl,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 12.h,
                right: 12.w,
                left: 12.w,
                bottom: 20.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextFontStyle.headline18w600c1A1A1AsfPro,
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
                            color: statusBgColor ?? AppColor.cCAEDFF,
                          ),
                          child: Text(
                            statusLabel!,
                            style: TextFontStyle.headline12w300cA0A4B8sfPro,
                          ),
                        ),
                    ],
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    location,
                    style: TextFontStyle.headline14w400c52595FsfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                  UIHelper.verticalSpace(10.h),
                  Text(
                    dateRange,
                    style: TextFontStyle.headline14w400c6C757DsfPro,
                  ),
                  // if (images.isNotEmpty) ...[

                  // ],
                  UIHelper.verticalSpace(10.h),
                  SizedBox(
                    height: 32.h,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: List.generate(data?.members?.length ?? 0, (
                        index,
                      ) {
                        final iamges = data?.members?[index].image;
                        if (iamges != null && iamges.isNotEmpty) {
                          log('Image exists for member $index: $iamges');
                        } else {
                          log('No image for member $index');
                        }

                        return Positioned(
                          left: index * 24,
                          child: ClipOval(
                            //radius: 16,
                            child: CustomNetworkImage(
                              urls: iamges ?? "",
                              borderRadius: 100.r,
                            ),
                          ),
                        );
                      }),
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
