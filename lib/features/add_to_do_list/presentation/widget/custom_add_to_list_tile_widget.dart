import 'package:claradonaldson_app/common/custom_container_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomAddToDoListTileWidget extends StatelessWidget {
  final String titile;
  final String date;
  final String name;
  final String icons;
  final bool? isIcons;
  final VoidCallback onTap;
  final VoidCallback iconTap;
  const CustomAddToDoListTileWidget({
    super.key,
    required this.titile,
    required this.date,
    required this.name,
    required this.icons,
    this.isIcons,
    required this.onTap,
    required this.iconTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainerWidget(
        child: Row(
          spacing: 12.w,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            isIcons == true
                ? GestureDetector(
                  onTap: onTap,
                  child: SvgPicture.asset(icons, width: 16.w),
                )
                : const SizedBox.shrink(),
            Expanded(
              child: Column(
                spacing: 4.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titile, style: TextFontStyle.headline14w500c1A1A1AsfPro),
                  Text(
                    date,
                    style: TextFontStyle.headline14w400c6C757DsfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 4.h,
              children: [
                GestureDetector(
                  onTap: iconTap,
                  child: Icon(Icons.close, color: AppColor.c993737),
                ),
                Text(
                  name,
                  style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                    color: AppColor.c0D9488,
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
