import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDateSelected extends StatelessWidget {
  final String day;
  final String date;
  final Color backgroundColor;
  final TextStyle textStyle;
  final TextStyle dayStytle;
  final bool hasBooking;
  final bool isSelected;

  const CustomDateSelected({
    super.key,
    required this.day,
    required this.date,
    required this.backgroundColor,
    required this.textStyle,
    required this.dayStytle,
    this.hasBooking = false,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50.w, // Restored fixed design width
      height: 65.h, // Restored fixed design height
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Text(day, style: dayStytle),
            ),
          ),
          SizedBox(height: 2.h),
          Text(date, style: textStyle),
          if (hasBooking) ...[
            SizedBox(height: 4.h),
            Container(
              width: 6.w,
              height: 6.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? Colors.white : const Color(0xFF2C3E50),
              ),
            ),
          ] else ...[
            // Invisible placeholder to keep the text vertically centered the same way
            SizedBox(height: 4.h),
            SizedBox(height: 6.w),
          ],
        ],
      ),
    );
  }
}
