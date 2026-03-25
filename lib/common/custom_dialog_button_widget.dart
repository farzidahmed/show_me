import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDialogButtonWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String name;
  final TextStyle? textStyle;
  const CustomDialogButtonWidget({
    super.key,
    required this.onTap,
    required this.name, this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 20.w),
        decoration: BoxDecoration(
          color: AppColor.c2C3E50,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Center(
          child: Text(
            name,
            style:textStyle?? TextFontStyle.headline12w400c6C757DsfPro.copyWith(
              color: AppColor.cFFFFFF,
            ),
          ),
        ),
      ),
    );
  }
}
