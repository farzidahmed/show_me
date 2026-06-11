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
      child: SizedBox(
        height: 240.h,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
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
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  // RichText(
                  //   text: TextSpan(
                  //     text: "$textPrefix ",
                  //     style: TextFontStyle.headline20w600c1A1A1AsfPro.copyWith(
                  //       fontWeight: FontWeight.w400,
                  //       color: AppColor.c353535,
                  //     ),
                  //     children: [
                  //       TextSpan(
                  //         text: personName,
                  //         style: TextFontStyle.headline20w600c1A1A1AsfPro
                  //             .copyWith(
                  //               color: AppColor.c1A1A1A,
                  //               fontWeight: FontWeight.w600,
                  //             ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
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
                  // Text(
                  //   amount,
                  //   style: TextFontStyle.headline18w600c1A1A1AsfPro.copyWith(
                  //     fontWeight: FontWeight.w700,
                  //   ),
                  // ),
                ],
              ),
            ),
            Positioned(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              top: 168.h,
              left: 0,
              right: 0,
              child: Align(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: onPressed,
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      vertical: 16.h,
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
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
      ),
    );
  }
}
