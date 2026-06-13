import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomHomeHeadlingWidget extends StatelessWidget {
  final Data profileData;
  const CustomHomeHeadlingWidget({super.key, required this.profileData});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10.w,
      children: [
        ClipOval(
          child: CustomNetworkImage(
            width: 48.h,
            height: 48.h,
            urls:
                (profileData.avatar != null && profileData.avatar!.isNotEmpty)
                    ? profileData.avatar!
                    : "https://media.istockphoto.com/id/2221915585/vector/grey-avatar-icon-user-avatar-photo-icon-social-media-user-icon-vector.jpg?s=612x612&w=0&k=20&c=9CObBqL8r65oVfHE4hyEqpyb8FwK7VfDqF1qXD5YMz4=",
          ),
        ),
        Expanded(
          child: Column(
            spacing: 4.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                // DESIGN DOC FIX — Issue #4:
                // The API returns the full name in all-lowercase (e.g. "clara donaldson").
                // The design spec requires title-case display throughout the app
                // (e.g. "Hi, Clara Donaldson"). We apply _toTitleCase() at render
                // time so the API value itself is never mutated.
                "Hi, ${_toTitleCase(profileData.fullName ?? "")}",
                style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                  color: AppColor.c454545,
                ),
              ),
              Text(
                "Welcome ",
                style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                  color: AppColor.c6C757D,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            NavigationService.navigateTo(Routes.profileScreen);
          },
          child: SvgPicture.asset(Assets.icons.menuIcon, width: 24.w),
        ),
        // GestureDetector(
        //   onTap: () {
        //     NavigationService.navigateTo(Routes.notificationScreen);
        //   },
        //   child: SvgPicture.asset(Assets.icons.notificationIcons),
        // ),
      ],
    );
  }
}

// DESIGN DOC FIX — Issue #4 (helper):
// Converts a string like "clara donaldson" → "Clara Donaldson".
// Capitalises the first letter of every space-separated word.
String _toTitleCase(String input) {
  if (input.isEmpty) return input;
  return input
      .split(' ')
      .map(
        (word) =>
            word.isEmpty
                ? word
                : '${word[0].toUpperCase()}${word.substring(1)}',
      )
      .join(' ');
}
