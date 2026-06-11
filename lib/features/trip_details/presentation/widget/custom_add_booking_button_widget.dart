import 'package:claradonaldson_app/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAddBookingButtonWidget extends StatelessWidget {
  final VoidCallback? onTap;
  const CustomAddBookingButtonWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48.h,
        width: 48.w,
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          color: AppColor.c3C4D5E,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.add, size: 28.sp, color: AppColor.cFFFFFF),
      ),
    );
  }
}
