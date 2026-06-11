import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: AppColor.cFFFFFF),
        child: Column(
          spacing: 8.h,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                Assets.images.splashImg7.path,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                width: 240.w,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                height: 72.h,
              ),
            ),
            Text(
              "Your travel, simplified",
              style: TextFontStyle.headline16w500C9A9A9AsfPro,
            ),
          ],
        ),
      ),
    );
  }
}
