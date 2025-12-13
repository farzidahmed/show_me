import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';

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
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: dayStytle ?? TextFontStyle.headline14w400c52595FsfPro,
          ),
          SizedBox(height: 4),
          Text(
            date,
            style: textStyle ?? TextFontStyle.headline14w400c52595FsfPro,
          ),
        ],
      ),
    );
  }
}
