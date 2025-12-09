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
            urls: profileData.avatar ?? "",
            // "https://icon2.cleanpng.com/20240328/zfv/transparent-indian-woman-meditation-yoga-spirituality-relaxati-woman-in-white-sari-meditating-peacefully6605b8d815cf29.35211639.webp",
          ),
        ),
        Expanded(
          child: Column(
            spacing: 4.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hi, ${profileData.fullName ?? ""}",
                style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                  color: AppColor.c454545,
                ),
              ),
              Text(
                "Welcome back",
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
          child: SvgPicture.asset(Assets.icons.menuIcon),
        ),
      ],
    );
  }
}
