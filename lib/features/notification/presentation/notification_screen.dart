import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/notification/presentation/widget/custom_swithcher_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool genarel = false;
  bool sound = false;
  bool vibrate = false;
  bool silet = false;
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
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            Text(
              "Notifications",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: Padding(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            Divider(thickness: 1, color: AppColor.c87ADB7),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "General Notifications",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                CustomSwitch(
                  value: genarel,
                  onChanged: (val) {
                    setState(() {
                      genarel = val;
                    });
                  },
                ),
              ],
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Divider(thickness: 1, color: AppColor.cE6E6E6),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sound",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                CustomSwitch(
                  value: sound,
                  onChanged: (val) {
                    setState(() {
                      sound = val;
                    });
                  },
                ),
              ],
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Divider(thickness: 1, color: AppColor.cE6E6E6),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Vibrate",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                CustomSwitch(
                  value: vibrate,
                  onChanged: (val) {
                    setState(() {
                      vibrate = val;
                    });
                  },
                ),
              ],
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Divider(thickness: 1, color: AppColor.cE6E6E6),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Silent",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                CustomSwitch(
                  value: silet,
                  onChanged: (val) {
                    setState(() {
                      silet = val;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
