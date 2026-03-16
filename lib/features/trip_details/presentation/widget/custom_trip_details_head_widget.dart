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
                        height: 140.h,
                        width: double.infinity,
                        urls: img,
                        
                      ),
                    ),
                    Positioned(
                      right: 10.w,
                      top: 10.h,
                      child: GestureDetector(
                        onTap: onTap,
                        child: SvgPicture.asset(
                          width: 36.h,
                          Assets.icons.editTripIcon,
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: 12.h,
                    bottom: 20.h,
                    left: 12.w,
                    right: 12.w,
                  ),
                  child: Text(
                    tile,
                    style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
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
