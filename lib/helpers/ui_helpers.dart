import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'navigation_service.dart';

/// Contains useful consts to reduce boilerplate and duplicate code
final class UIHelper {
  UIHelper._();
  // Vertical spacing constants (8pt grid)
  static final double _verticalSpaceSmall = 8.0.h;
  static final double _verticalSpaceMedium = 16.0.h;
  // ignore: unused_field
  static final double _verticalSpaceMediumLarge = 24.0.h;
  static final double _verticalSpaceSemiLarge = 32.0.h;
  static final double _verticalSpaceLarge = 48.0.h;
  static final double _verticalSpaceExtraLarge = 64.0.h;

  // Horizontal spacing constants (8pt grid)
  static final double _horizontalSpaceSmall = 8.0.w;
  static final double _horizontalSpaceMedium = 16.0.w;
  static final double _horizontalSpaceSemiLarge = 32.0.w;
  static final double _horizontalSpaceLarge = 48.0.w;

  static Widget verticalSpaceSmall = SizedBox(height: _verticalSpaceSmall);
  static Widget verticalSpaceMedium = SizedBox(height: _verticalSpaceMedium);
  static Widget verticalSpaceMediumLarge = SizedBox(
    height: _verticalSpaceMediumLarge,
  );
  static Widget verticalSpaceSemiLarge = SizedBox(
    height: _verticalSpaceSemiLarge,
  );
  static Widget verticalSpaceLarge = SizedBox(height: _verticalSpaceLarge);
  static Widget verticalSpaceExtraLarge = SizedBox(
    height: _verticalSpaceExtraLarge,
  );

  static Widget horizontalSpaceSmall = SizedBox(width: _horizontalSpaceSmall);
  static Widget horizontalSpaceMedium = SizedBox(width: _horizontalSpaceMedium);
  static Widget horizontalSpaceSemiLarge = SizedBox(
    width: _horizontalSpaceSemiLarge,
  );
  static Widget horizontalSpaceLarge = SizedBox(width: _horizontalSpaceLarge);

  static Widget horizontalSpace(double width) => SizedBox(width: width);
  static Widget verticalSpace(double height) => SizedBox(height: height);

  static double safePadding() =>
      MediaQuery.of(NavigationService.context).padding.top;

  //   static Widget customDivider({required double? width}) => Container(
  //         height: .6.h,
  //         color: AppColors.cDFE3E8,
  //         width: width ?? double.infinity,
  //       );

  static double kDefaulutPadding() => 20.sp;
}
