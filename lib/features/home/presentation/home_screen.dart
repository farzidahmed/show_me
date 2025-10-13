import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_destination_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_home_headling_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_trip_card_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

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
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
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
              CustomDestinationCard(
                title: "Summer in Santorini",
                location: "Santorini, Greece",
                dateRange: "Jul 15 - 22, 2025",
                imageUrl:
                    "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                statusLabel: "Upcoming",
                participantImages: [
                  "https://randomuser.me/api/portraits/women/1.jpg",
                  "https://randomuser.me/api/portraits/men/2.jpg",
                  "https://randomuser.me/api/portraits/women/3.jpg",
                ],
                onTap: () {
                  NavigationService.navigateTo(Routes.tripDetailsScreen);
                },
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
                  return CustomTripCardWidget(
                    title: "Business Trip Tokyo",
                    location: "Tokyo, Japan",
                    dateRange: "Jun 10 - 15, 2025",
                    imageUrl:
                        "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                    statusLabel: "Current",
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          //  showPickImageBottomSheet(context, imagePath);
          showAddtripDialog(context: context);
        },
        child: Container(
          height: 48.h,
          width: 48.w,
          padding: EdgeInsets.all(10.sp),
          decoration: BoxDecoration(
            color: AppColor.c3C4D5E,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.add, size: 28.sp, color: AppColor.cFFFFFF),
        ),
      ),
    );
  }
}
