import 'package:cached_network_image/cached_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

import '../gen/assets.gen.dart';

class CustomNetworkImage extends StatelessWidget {
  final String urls;
  final double? width;
  final double? height;
  final double? borderRadius;

  const CustomNetworkImage({
    super.key,
    required this.urls,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 0.0),
      child: CachedNetworkImage(
        imageUrl: urls,
        width: width ?? 70.w,
        height: height ?? 70.h,
        fit: BoxFit.cover,
        placeholder:
            (context, url) => Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                width: width ?? 90.w,
                height: height ?? 70.h,
                color: Colors.white,
              ),
            ),
        errorWidget:
            (context, url, error) => Container(
              width: width ?? 90.w,
              height: height ?? 70.h,
              color: AppColor.cFFFFFF,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColor.cFFFFFF,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColor.cE2E5F0),
                ),
                child: Center(
                  child: Container(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    padding: EdgeInsets.all(16.sp),
                    decoration: const BoxDecoration(
                      color: AppColor.cEEF1F5,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.albumsIcon2,
                      width: 24.w,
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
