import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';

class TextFontStyle {
  TextFontStyle._();

  static final headline48w600CFFFFFFInter = TextStyle(
    color: AppColors.cFFFFFF,
    fontSize: 48.sp,
    fontWeight: FontWeight.w600,
    fontFamily: Assets.fonts.inter,
  );

  static final headline32w600CFFFFFFInter = TextStyle(
    color: AppColors.cFFFFFF,
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    fontFamily: Assets.fonts.inter,
  );

  static final headline14w500C212B36Inter = TextStyle(
    color: AppColors.c212B36,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: Assets.fonts.inter,
  );

  static final headline14w400C9A9A9AInter = TextStyle(
    color: AppColors.c9A9A9A,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: Assets.fonts.inter,
  );
}
