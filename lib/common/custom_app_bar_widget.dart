import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBarWidget extends StatelessWidget {
  final String titile;
  const CustomAppBarWidget({super.key, required this.titile});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        GestureDetector(
          onTap: () {
            NavigationService.goBack;
          },
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
        ),
        Text(titile, style: TextFontStyle.headline20w600c1A1A1AsfPro),
      ],
    );
  }
}
