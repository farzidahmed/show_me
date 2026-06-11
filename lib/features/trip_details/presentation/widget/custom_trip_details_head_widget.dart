import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTripDetailsHeadWidget extends StatelessWidget {
  final String img;
  final String tile;
  final VoidCallback onTap;
  const CustomTripDetailsHeadWidget({
    super.key,
    required this.img,
    required this.tile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        color: AppColor.cFFFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 4,
            offset: Offset(0, 1),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(14.r),
              topRight: Radius.circular(14.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CustomNetworkImage(
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        height: 176.h,
                        width: double.infinity,
                        urls: img,
                      ),
                    ),
                    Positioned(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      right: 8.w,
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      top: 8.h,
                      child: GestureDetector(
                        onTap: onTap,
                        child: SvgPicture.asset(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          width: 32.h,
                          Assets.icons.editTripIcon,
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsetsGeometry.only(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    top: 16.h,
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    bottom: 16.h,
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    left: 16.w,
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    right: 16.w,
                  ),
                  child: Text(
                    tile,
                    style: TextFontStyle.headline22w600c1A1A1AsfPro,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
