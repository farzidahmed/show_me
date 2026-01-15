import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';

class RequirTextWidget extends StatelessWidget {
  final String text;
  const RequirTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
          color: AppColor.c6C757D,
        ),
        children: [TextSpan(text: " *", style: TextStyle(color: Colors.red))],
      ),
    );
  }
}
