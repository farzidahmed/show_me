import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDestinationCard extends StatelessWidget {
  final String title;
  final String location;
  final String dateRange;
  final String imageUrl;
  final String? statusLabel;
  final Color? statusBgColor;
  final VoidCallback? onTap;
  final Datum? data;

  const CustomDestinationCard({
    super.key,
    required this.title,
    required this.location,
    required this.dateRange,
    required this.imageUrl,
    this.statusLabel,
    this.statusBgColor,
    this.onTap,
    this.data,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        width: 336.w,
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0x142C3E50),
              blurRadius: 4,
              offset: const Offset(0, 1),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14.r),
                topRight: Radius.circular(14.r),
              ),
              child: CustomNetworkImage(
                width: double.infinity,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                height: 176.h,
                urls: imageUrl,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                top: 16.h,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                right: 16.w,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                left: 16.w,
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                bottom: 16.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextFontStyle.headline18w600c1A1A1AsfPro,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (statusLabel != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.h,
                            horizontal: 8.w,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: statusBgColor ?? AppColor.cCAEDFF,
                          ),
                          child: Text(
                            statusLabel!,
                            style: TextFontStyle.headline12w300cA0A4B8sfPro,
                          ),
                        ),
                    ],
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    location,
                    style: TextFontStyle.headline14w500c1A1A1AsfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceSmall,
                  Text(
                    dateRange,
                    style: TextFontStyle.headline14w400c6C757DsfPro,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceSmall,
                  _buildMembersRow(data?.members ?? []),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMembersRow(List<Member> members) {
    if (members.isEmpty) return const SizedBox.shrink();

    const int maxVisible = 4;
    final int visibleCount =
        members.length > maxVisible ? maxVisible : members.length;
    final int overflow = members.length - maxVisible;
    final double avatarSize = 32.h;
    final double overlap = 20.h;

    return SizedBox(
      height: avatarSize,
      width: visibleCount * overlap + (overflow > 0 ? avatarSize : avatarSize),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ...List.generate(visibleCount, (index) {
            final member = members[index];
            final hasImage = member.image != null && member.image!.isNotEmpty;
            final initials =
                (member.fullName ?? '?')
                    .trim()
                    .split(' ')
                    .where((w) => w.isNotEmpty)
                    .take(2)
                    .map((w) => w[0].toUpperCase())
                    .join();

            return Positioned(
              left: index * overlap,
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.cEEF1F5,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child:
                    hasImage
                        ? ClipOval(
                          child: CustomNetworkImage(
                            height: 32.h,
                            width: 32.w,
                            urls: member.image!,
                            borderRadius: 100.r,
                          ),
                        )
                        : Center(
                          child: Text(
                            initials,
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColor.c2C3E50,
                            ),
                          ),
                        ),
              ),
            );
          }),
          if (overflow > 0)
            Positioned(
              left: visibleCount * overlap,
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.c2C3E50,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    '+$overflow',
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
