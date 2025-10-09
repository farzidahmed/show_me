import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> images = [
    'https://www.georgetown.edu/wp-content/uploads/2022/02/Jkramerheadshot-scaled-e1645036825432-1050x1050-c-default.jpg',
    "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg",
    "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "ShowMe",
                  style: TextFontStyle.headline28w600c2C3E50sfPro,
                ),
              ),

              UIHelper.verticalSpace(20.h),
              // home headline
              CustomHomeHeadlingWidget(),
              UIHelper.verticalSpace(16.h),
              CustomFormField(
                prefixIcon: Padding(
                  padding: EdgeInsets.all(2.sp),
                  child: SvgPicture.asset(Assets.icons.searchIcon),
                ),
                hintText: "Search trips",
                fillColor: AppColor.cFFFFFF,
                borderRadius: 14.r,
              ),
              UIHelper.verticalSpace(20.h),
              Text(
                "Upcoming Trips",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
              UIHelper.verticalSpace(12.h),
              Container(
                decoration: BoxDecoration(
                  color: AppColor.cFFFFFF,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x142C3E50),
                      blurRadius: 4,
                      offset: Offset(0, 1),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.only(
                        topLeft: Radius.circular(14.r),
                        topRight: Radius.circular(14.r),
                      ),
                      child: CustomNetworkImage(
                        width: double.infinity,
                        height: 180.h,
                        urls:
                            "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.only(
                        top: 12.h,
                        right: 12.w,
                        left: 12.w,
                        bottom: 20.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Summer in Santorini",
                                style: TextFontStyle.headline18w600c1A1A1AsfPro,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: 4.h,
                                  horizontal: 8.w,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  color: AppColor.cCAEDFF,
                                ),
                                child: Text(
                                  "Upcoming",
                                  style:
                                      TextFontStyle.headline12w300cA0A4B8sfPro,
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(4.h),
                          Text(
                            "Santorini, Greece",
                            style: TextFontStyle.headline14w400c52595FsfPro
                                .copyWith(color: AppColor.c6C757D),
                          ),
                          UIHelper.verticalSpace(10.h),
                          Text(
                            "Jul 15 - 22, 2025",
                            style: TextFontStyle.headline14w400c6C757DsfPro,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpace(32.h),
              Text(
                "Past Trips",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
              UIHelper.verticalSpace(16.h),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    padding: EdgeInsets.all(8.sp),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColor.cE2E5F0),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x0A001C52),
                          blurRadius: 4,
                          offset: Offset(0, 0),
                          spreadRadius: 0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(14.h),
                      color: AppColor.cFFFFFF,
                    ),
                    child: Row(
                      spacing: 8.w,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(8.r),
                          child: CustomNetworkImage(
                            urls:
                                "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Business Trip Tokyo",
                                    style: TextFontStyle
                                        .headline16w500C9A9A9AsfPro
                                        .copyWith(color: AppColor.c1A1A1A),
                                  ),

                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 4.h,
                                      horizontal: 8.w,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12.r),
                                      color: AppColor.cEBF0F5,
                                    ),
                                    child: Text(
                                      "Current",
                                      style: TextFontStyle
                                          .headline12w300cA0A4B8sfPro
                                          .copyWith(color: AppColor.c637381),
                                    ),
                                  ),
                                ],
                              ),
                              UIHelper.verticalSpace(4.h),
                              Text(
                                "Tokyo, Japan",
                                style: TextFontStyle.headline12w300cA0A4B8sfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),
                              UIHelper.verticalSpace(8.h),
                              Text(
                                "Jun 10 - 15, 2025",
                                style: TextFontStyle.headline12w300cA0A4B8sfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomHomeHeadlingWidget extends StatelessWidget {
  const CustomHomeHeadlingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.w,
      children: [
        ClipOval(
          child: CustomNetworkImage(
            width: 48.h,
            height: 48.h,
            urls:
                "https://icon2.cleanpng.com/20240328/zfv/transparent-indian-woman-meditation-yoga-spirituality-relaxati-woman-in-white-sari-meditating-peacefully6605b8d815cf29.35211639.webp",
          ),
        ),
        Column(
          spacing: 4.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi, Saima!",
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
      ],
    );
  }
}
