import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/gen/colors.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomWalletItemWidget extends StatelessWidget {
  final String title;
  final String number;
  final String country;
  final String expiryDate;
  final String iconPath;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CustomWalletItemWidget({
    super.key,
    required this.title,
    required this.number,
    required this.country,
    required this.expiryDate,
    required this.iconPath,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        margin: EdgeInsets.only(bottom: 16.h),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          border: Border.all(color: AppColor.cE2E5F0),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(8.sp),
              decoration: BoxDecoration(
                color: AppColor.cF0F9FF,
                border: Border.all(color: AppColor.cBAE6FD),
                borderRadius: BorderRadius.circular(8.r),
              ),
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child:
                  iconPath.startsWith('http')
                      ? SvgPicture.network(iconPath, width: 16.w)
                      : SvgPicture.asset(
                        iconPath.isEmpty ? Assets.icons.passIcon : iconPath,
                        width: 16.w,
                      ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceSmall,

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
                          overflow: TextOverflow.ellipsis,
                          style: TextFontStyle.headline16w500C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                        ),
                      ),
                      PopupMenuButton<String>(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        onSelected: (value) {
                          if (value == 'Edit') {
                            onEdit?.call();
                          } else if (value == 'Delete') {
                            onDelete?.call();
                          }
                        },
                        itemBuilder:
                            (context) => [
                              PopupMenuItem<String>(
                                value: 'Edit',
                                child: Text(
                                  'Edit',
                                  style: TextFontStyle
                                      .headline16w400c52595FsfPro
                                      .copyWith(color: AppColor.c637381),
                                ),
                              ),
                              PopupMenuItem<String>(
                                value: 'Delete',
                                child: Text(
                                  'Delete',
                                  style: TextFontStyle
                                      .headline16w400c52595FsfPro
                                      .copyWith(color: AppColor.cFF4842),
                                ),
                              ),
                            ],
                        child: Icon(
                          Icons.more_vert,
                          color: Colors.black,
                          size: 22.w,
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpaceSmall,

                  /// Number
                  if (number.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Row(
                        children: [
                          Text(
                            "Number: ",
                            style: TextFontStyle.headline14w500c52595FsfPro
                                .copyWith(color: AppColor.c6C757D),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            number,
                            style: TextFontStyle.headline14w400c3D4040sfPro
                                .copyWith(color: AppColor.c6C757D),
                          ),
                        ],
                      ),
                    ),

                  if (country.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: 4.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.locationIcons,
                            width: 16.w,
                            height: 16.h, // height add করা ভালো
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            country,
                            style: TextFontStyle.headline14w400c3D4040sfPro
                                .copyWith(color: AppColor.c6C757D),
                          ),
                        ],
                      ),
                    ),

                  /// Expiry
                  if (expiryDate.isNotEmpty)
                    Row(
                      children: [
                        SvgPicture.asset(Assets.icons.tablerClock, width: 16.w),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            "Expires : $expiryDate",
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
      ),
    );
  }
}
