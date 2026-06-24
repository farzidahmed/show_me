import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDateSelected extends StatelessWidget {
  final String day;
  final String date;
  final Color backgroundColor;
  final TextStyle textStyle;
  final TextStyle dayStytle;

  const CustomDateSelected({
    super.key,
    required this.day,
    required this.date,
    required this.backgroundColor,
    required this.textStyle,
    required this.dayStytle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 65,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: dayStytle),
          SizedBox(height: 4),
          Text(date, style: textStyle),
        ],
      ),
    );
  }
}
