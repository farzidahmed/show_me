import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTravelExpenseTIleWidget extends StatelessWidget {
  final String title;
  final String dateRange;
  final String participants;
  final String peopleIconPath;
  final String editIconPath;
  final VoidCallback? onEdit;
  final VoidCallback? onTap;
  final bool? isEdit;
  const CustomTravelExpenseTIleWidget({
    super.key,
    required this.title,
    required this.dateRange,
    required this.participants,
    required this.peopleIconPath,
    required this.editIconPath,
    this.onEdit,
    this.onTap,
    this.isEdit,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColor.cE2E5F0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    dateRange,
                    style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      SvgPicture.asset(
                        peopleIconPath,
                        height: 16.h,
                        width: 16.w,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          participants,
                          style: TextFontStyle.headline14w400c3D4040sfPro
                              .copyWith(color: AppColor.c6C757D),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isEdit == true)
              GestureDetector(
                onTap: onEdit,
                child: SvgPicture.asset(
                  editIconPath,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
