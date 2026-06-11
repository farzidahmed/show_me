import 'package:claradonaldson_app/common/custom_container_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomToDoListTileWidget extends StatelessWidget {
  final String tripTitle;
  final String dateRange;
  final String travelers;
  final String progressText;
  final String iconPath;
  final bool isCompleted;
  final VoidCallback onTap;

  const CustomToDoListTileWidget({
    super.key,
    required this.tripTitle,
    required this.dateRange,
    required this.travelers,
    required this.progressText,
    required this.iconPath,
    this.isCompleted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainerWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8.h,
          children: [
            Row(
              spacing: 4.w,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    tripTitle,
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                ),
                SvgPicture.asset(
                  iconPath,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  width: 16.w,
                  colorFilter:
                      isCompleted
                          ? null
                          : ColorFilter.mode(AppColor.c6C757D, BlendMode.srcIn),
                ),
                Text(
                  progressText,
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
              ],
            ),
            Text(
              dateRange,
              style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                color: AppColor.c6C757D,
              ),
            ),
            Row(
              spacing: 4.h,
              children: [
                SvgPicture.asset(Assets.icons.peopleIcon),
                Expanded(
                  child: Text(
                    travelers,
                    style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
