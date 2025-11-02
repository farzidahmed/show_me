import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 12.w,
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            Text("Settings", style: TextFontStyle.headline20w600c1A1A1AsfPro),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Center(
              child: CustomNetworkImage(
                width: 96.w,
                height: 96.h,
                borderRadius: 100.r,
                urls:
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVQuPfbzo4ZVuWBAr-zXFgaIAIqlwkAnrDkA&s",
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text("Clara", style: TextFontStyle.headline18w600c1A1A1AsfPro),
          ],
        ),
      ),
    );
  }
}
