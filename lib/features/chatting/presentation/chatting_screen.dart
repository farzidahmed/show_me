import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChattingScreen extends StatefulWidget {
  const ChattingScreen({super.key});

  @override
  State<ChattingScreen> createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  final List<Map<String, dynamic>> messages = [
    {"text": "Hello there!", "time": "10:30 AM", "isSent": true},
    {"text": "Hi! How are you?", "time": "10:31 AM", "isSent": false},
    {"text": "I’m good, thanks!", "time": "10:32 AM", "isSent": true},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, 
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => NavigationService.goBack,
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            SizedBox(width: 12.w),
            Text(
              "Chat on Messenger",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// Messages list
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final bool isSent = msg["isSent"] ?? false;

                  return Row(
                    mainAxisAlignment:
                        isSent
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment:
                            isSent
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(bottom: 8.h),
                            padding: EdgeInsets.all(12.sp),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.7,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isSent ? AppColor.c2C3E50 : AppColor.cE6E6E6,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10.r),
                                topRight: Radius.circular(10.r),
                                bottomLeft:
                                    isSent
                                        ? Radius.circular(10.r)
                                        : Radius.circular(0),
                                bottomRight:
                                    isSent
                                        ? Radius.circular(0)
                                        : Radius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              msg["text"] ?? "",
                              style:
                                  isSent
                                      ? TextFontStyle.headline14w400c3D4040sfPro
                                          .copyWith(color: AppColor.cFFFFFF)
                                      : TextFontStyle.headline14w400c3D4040sfPro
                                          .copyWith(color: AppColor.c6C757D),
                            ),
                          ),
                          UIHelper.verticalSpace(10.h),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),

            /// Input field (moves above keyboard automatically)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: CustomFormField(
                hintText: 'Ask a question...',
                fillColor: AppColor.cFFFFFF,
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(Assets.icons.sendIcons, width: 40.w),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
