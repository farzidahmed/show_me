import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/notification_screen/model/notification_model.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    notificationRx.notification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: StreamBuilder(
            stream: notificationRx.getNotificationStream,
            builder: (context, snapShot) {
              if (snapShot.connectionState == ConnectionState.waiting) {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  itemBuilder:
                      (context, index) => Padding(
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: AppColor.cFFFFFF,
                              borderRadius: BorderRadius.circular(8.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0x142C3E50),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              spacing: 10.w,
                              children: [
                                CircleAvatar(child: Icon(Icons.person)),
                                Expanded(
                                  child: Column(
                                    spacing: 6.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                        height: 16.h,
                                        width: 120.w,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                        height: 16.h,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            4.r,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        spacing: 12.w,
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              horizontal: 8.w,
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              vertical: 8.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                            ),
                                            child: Container(
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              width: 32.w,
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              height: 16.h,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(4.r),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              horizontal: 8.w,
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              vertical: 8.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                            ),
                                            child: Container(
                                              width: 40.w,
                                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                              height: 16.h,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(4.r),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                );
              } else if (snapShot.hasData) {
                NotificationResponse notificationResponse = snapShot.data;
                return Column(
                  children: [
                    // ListTile(
                    //   leading: CircleAvatar(child: Icon(Icons.person)),
                    //   title: Text(
                    //     "John Doe",
                    //     style: TextFontStyle.headline18w500c1A1A1AsfPro,
                    //   ),
                    //   subtitle: Text(
                    //     "Your trip is scheduled for tomorrow.",
                    //     style: TextFontStyle.headline14w400c3D4040sfPro,
                    //   ),
                    //   trailing: Text(
                    //     "10:00 AM",
                    //     style: TextFontStyle.headline12w300cA0A4B8sfPro.copyWith(
                    //       color: AppColor.c6C757D,
                    //     ),

                    //   ),
                    // ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: notificationResponse.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        final notificationData =
                            notificationResponse.data?[index];
                        return Padding(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: AppColor.cFFFFFF,
                              borderRadius: BorderRadius.circular(8.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0x142C3E50),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              spacing: 10.w,
                              children: [
                                CircleAvatar(child: Icon(Icons.person)),

                                Expanded(
                                  child: Column(
                                    spacing: 6.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        notificationData?.title ?? "",
                                        style:
                                            TextFontStyle
                                                .headline18w500c1A1A1AsfPro,
                                      ),
                                      Text(
                                        notificationData?.message ?? "",
                                        style:
                                            TextFontStyle
                                                .headline14w400c3D4040sfPro,
                                      ),
                                      if (notificationData?.isInvited == true)
                                        Row(
                                          spacing: 12.w,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                tripAcceptRx
                                                    .tripAcceptNotification(
                                                      notificationData?.token ??
                                                          "",
                                                    )
                                                    .waitingForSucess()
                                                    .then((success) {
                                                      if (success) {
                                                        notificationRx
                                                            .notification();
                                                        ToastUtil.showLongToast(
                                                          "Trip Accepted",
                                                        );
                                                      }
                                                    });
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                                  horizontal: 8.w,
                                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                                  vertical: 8.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColor.cA0A4B8,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        20.r,
                                                      ),
                                                ),
                                                child: Text(
                                                  "Acceppt",
                                                  style:
                                                      TextFontStyle
                                                          .headline12w500c6C757DsfPro,
                                                ),
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                tripInviteRx
                                                    .tripInviteNotification(
                                                      notificationData?.token ??
                                                          "",
                                                    )
                                                    .waitingForSucess()
                                                    .then((success) {
                                                      if (success) {
                                                        notificationRx
                                                            .notification();
                                                        ToastUtil.showLongToast(
                                                          "Trip Declined",
                                                        );
                                                      }
                                                    });
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                                  horizontal: 8.w,
                                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                                  vertical: 8.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.redAccent,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        20.r,
                                                      ),
                                                ),
                                                child: Text(
                                                  "Decline",
                                                  style: TextFontStyle
                                                      .headline12w500c6C757DsfPro
                                                      .copyWith(
                                                        color: Colors.redAccent,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
