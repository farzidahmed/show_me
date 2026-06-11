import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAddDocumentsContainerWidget extends StatelessWidget {
  final int id;
  const CustomAddDocumentsContainerWidget({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        log("Memberid>>>>>>>>>>>>>$id");
        showAddDocuments(context: context, id: id);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),
        child: DottedBorder(
          options: RectDottedBorderOptions(
            dashPattern: [5, 3],
            strokeWidth: 1.5,
            color: AppColor.cE2E5F0,
          ),
          child: Container(
            padding: EdgeInsets.all(16.sp),
            decoration: BoxDecoration(
              color: AppColor.cFFFFFF,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  padding: EdgeInsets.all(16.sp),
                  decoration: BoxDecoration(
                    color: AppColor.cEEF1F5,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.add, size: 18.h),
                ),
                UIHelper.verticalSpaceSmall,
                Text(
                  "Add Document",
                  style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceMedium,
                Text(
                  "Upload passports, visas, insurance, or other travel documents",
                  style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                    fontWeight: FontWeight.w200,
                    color: AppColor.c6C757D,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
