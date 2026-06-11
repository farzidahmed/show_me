import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/privecy_policy/model/privacy_policy_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class PrivecyPolicyScreen extends StatefulWidget {
  const PrivecyPolicyScreen({super.key});

  @override
  State<PrivecyPolicyScreen> createState() => _PrivecyPolicyScreenState();
}

class _PrivecyPolicyScreenState extends State<PrivecyPolicyScreen> {
  @override
  void initState() {
    privecyPolicyRx.privecyPolicy();
    super.initState();
  }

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
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.horizontalSpaceMedium,
            Text(
              "Privacy Policy",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: StreamBuilder(
          stream: privecyPolicyRx.getTermsStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapShot.hasData) {
              PrivecyPolicyResponse response = snapShot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HtmlWidget(
                    // response.data?[0].pageContent ?? 'No description',
                    response.data?.content ?? "",
                    textStyle: TextFontStyle.headline16w400c52595FsfPro,
                    customStylesBuilder: (element) {
                      if (element.classes.contains('highlight')) {
                        return {'color': 'blue'};
                      }
                      return null;
                    },

                    customWidgetBuilder: (element) {
                      if (element.attributes['foo'] == 'bar') {
                        // Render a custom widget if needed
                      }
                      return null;
                    },

                    renderMode: RenderMode.column,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
