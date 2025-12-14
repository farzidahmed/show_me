import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TermdAndConditionScreen extends StatefulWidget {
  const TermdAndConditionScreen({super.key});

  @override
  State<TermdAndConditionScreen> createState() =>
      _TermdAndConditionScreenState();
}

class _TermdAndConditionScreenState extends State<TermdAndConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            SizedBox(width: 12.w),
            Text(
              "Terms And Conditions",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c3A3A3A,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
