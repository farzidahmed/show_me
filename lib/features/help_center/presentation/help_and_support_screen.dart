import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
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
              "Help & Support",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "We’re here for you ✨ If you need a hand, our team is just a message away.",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSemiLarge,
            Container(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              width: 32.w,
              height: 1.h,
              decoration: BoxDecoration(color: AppColor.c454F5B),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMediumLarge,
            Text(
              " 💬 Chat on Messenger",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              "Have a quick question or need instant help? Message us directly on Messenger — we usually reply within a few hours.",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            GestureDetector(
              onTap: () {
                chatCreateRx.chatCreate().waitingForSucess().then((success) {
                  if (success) {
                    NavigationService.navigateTo(Routes.chattingScreen);
                  }
                });
              },
              child: Text(
                "Open Messenger",
                style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                  color: AppColor.c3B67BC,
                ),
              ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSemiLarge,
            Container(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              width: 32.w,
              height: 1.h,
              decoration: BoxDecoration(color: AppColor.c454F5B),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMediumLarge,
            Text(
              "📩 Email Us",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            Text(
              "Prefer to write it out?",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            RichText(
              text: TextSpan(
                text: "Send us an email at ",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c454F5B,
                ),
                children: [
                  TextSpan(
                    text: 'support@showme.app ',
                    style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                      color: AppColor.c454F5B,
                    ),
                    children: [
                      TextSpan(
                        text: 'and we’ll get back to you within 24 hours.',
                        style: TextFontStyle.headline16w400c52595FsfPro
                            .copyWith(color: AppColor.c454F5B),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(4.h),
            GestureDetector(
              onTap: () {
                launchUrl(Uri.parse("mailto:support@showme.app"));
              },
              child: Text(
                "Send Email",
                style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                  color: AppColor.c3B67BC,
                ),
              ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSemiLarge,
            Container(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              width: 32.w,
              height: 1.h,
              decoration: BoxDecoration(color: AppColor.c454F5B),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMediumLarge,
            Text(
              "Availability",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            Text(
              "Monday to Friday, 09:00 – 18:00 CET",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSemiLarge,
            Text(
              "If Messenger isn’t available, please contact us by email.  ⸻  From the ShowMe team, with care 💛",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c454F5B,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
