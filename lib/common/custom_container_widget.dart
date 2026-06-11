import 'package:claradonaldson_app/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainerWidget extends StatelessWidget {
  final Widget? child;
  const CustomContainerWidget({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        borderRadius: BorderRadius.circular(14.h),
        border: Border.all(color: AppColor.cE2E5F0),
      ),child: child,
    );
  }
}