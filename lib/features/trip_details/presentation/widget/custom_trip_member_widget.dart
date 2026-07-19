import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class CustomTripMemeberWidget extends StatelessWidget {
  const CustomTripMemeberWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        borderRadius: BorderRadius.circular(14.h),
        border: Border(
          top: BorderSide(color: AppColor.cEEF1F5, width: 1.0),
          bottom: BorderSide(color: AppColor.cEEF1F5, width: 1.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Trip Members", style: TextFontStyle.headline18w500c1A1A1AsfPro),
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          UIHelper.verticalSpaceMedium,
          StreamBuilder(
            stream: getMemberListRx.getBookingStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Row(
                    spacing: 8.w,
                    children: [
                      Container(
                        width: 32.w,
                        height: 32.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        width: 32.w,
                        height: 32.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      UIHelper.horizontalSpaceSmall,
                      Container(
                        width: 100.w,
                        height: 16.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                );
              } else if (snapshot.hasData) {
                final MemberListResponse response = snapshot.data;
                final members = response.data ?? [];

                final participantImages =
                    members
                        .where(
                          (member) =>
                              member.image != null && member.image!.isNotEmpty,
                        )
                        .map((member) => member.image!)
                        .toList();

                final participantNames =
                    members
                        .map((member) {
                          if (member.permission == "owner") {
                            return "You";
                          }
                          return member.fullName ?? "";
                        })
                        .where((name) => name.isNotEmpty)
                        .toList();

                final namesText = participantNames.join(", ");

                return Column(
                  children: [
                    Row(
                      // spacing: 8.w,
                      children: [
                        if (participantImages.isNotEmpty)
                          SizedBox(
                            width: (participantImages.length * 24).w,
                            height: 32.h,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: List.generate(
                                participantImages.length > 5
                                    ? 5
                                    : participantImages.length, // Max 5 images
                                (index) {
                                  return Positioned(
                                    left: index * 24.w,
                                    child: CircleAvatar(
                                      radius: 16.r,
                                      backgroundImage: NetworkImage(
                                        participantImages[index],
                                      ),
                                      backgroundColor: Colors.grey[300],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        UIHelper.horizontalSpaceSmall,
                        if (participantImages.isEmpty)
                          CircleAvatar(
                            radius: 16.r,
                            backgroundColor: Colors.grey[300],
                            child: Icon(Icons.person, size: 20.sp),
                          ),

                        UIHelper.horizontalSpaceSmall,

                        // Dynamic names
                        Expanded(
                          child: Text(
                            namesText.isNotEmpty
                                ? namesText
                                : "No participants",
                            style: TextFontStyle.headline14w500c1A1A1AsfPro
                                .copyWith(color: AppColor.c6C757D),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
