import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_destination_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_home_headling_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_trip_card_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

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
  void initState() {
    getTripRx.getTrip(status: "current");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log("response");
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
              StreamBuilder(
                stream: getTripRx.getTripStream,
                builder: (context, snapShot) {
                  if (snapShot.connectionState == ConnectionState.waiting) {
                    return SizedBox.shrink();
                  } else if (snapShot.hasData) {
                    GetTripResponse response = snapShot.data;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 325.h,
                          child: ListView.builder(
                            physics: BouncingScrollPhysics(),
                            itemCount: response.data?.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final trip = response.data?[index];
                              if (response.data == null ||
                                  response.data!.isEmpty) {
                                return Center(
                                  child: Text(
                                    "Upcoming trip not found",
                                    style:
                                        TextFontStyle
                                            .headline20w600c1A1A1AsfPro,
                                    textAlign: TextAlign.center,
                                  ),
                                );
                              }
                              if (trip?.status == "upcoming") {
                                String formatDate(String? dateString) {
                                  if (dateString == null ||
                                      dateString.isEmpty) {
                                    return "";
                                  }

                                  try {
                                    DateTime date = DateTime.parse(dateString);
                                    return DateFormat(
                                      'MMM dd, yyyy',
                                    ).format(date); // Jul 15, 2025
                                  } catch (e) {
                                    return dateString; // Parse na hole original string return korbe
                                  }
                                }

                                return Padding(
                                  padding: EdgeInsets.only(right: 12.w),
                                  child: CustomDestinationCard(
                                    title: trip?.tripName ?? "",
                                    location: trip?.destination ?? "",
                                    dateRange:
                                        "${formatDate(trip?.startDate.toString() ?? "")} - ${formatDate(trip?.endDate.toString())}",
                                    imageUrl: trip?.image ?? "",
                                    // "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                                    statusLabel: trip?.status ?? "",
                                    participantImages: [
                                      "https://randomuser.me/api/portraits/women/1.jpg",
                                      "https://randomuser.me/api/portraits/men/2.jpg",
                                      "https://randomuser.me/api/portraits/women/3.jpg",
                                    ],
                                    onTap: () {
                                      NavigationService.navigateTo(
                                        Routes.tripDetailsScreen,
                                      );
                                    },
                                  ),
                                );
                              }
                              return Center(
                                child: Text(
                                  "Upcoming trip not found",
                                  style:
                                      TextFontStyle.headline20w600c1A1A1AsfPro,
                                  textAlign: TextAlign.center,
                                ),
                              );
                            },
                          ),
                        ),
                        UIHelper.verticalSpace(32.h),
                        Text(
                          "Current Trips",
                          style: TextFontStyle.headline20w600c1A1A1AsfPro,
                        ),
                        UIHelper.verticalSpace(16.h),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: response.data?.length,
                          itemBuilder: (context, index) {
                            final currentTrip = response.data?[index];
                            if (response.data == null ||
                                response.data!.isEmpty) {
                              return Center(
                                child: Text(
                                  "Current trip not found",
                                  style:
                                      TextFontStyle.headline20w600c1A1A1AsfPro,
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }
                            if (currentTrip?.status == "current") {
                              String formatDate(String? dateString) {
                                if (dateString == null || dateString.isEmpty) {
                                  return "";
                                }

                                try {
                                  DateTime date = DateTime.parse(dateString);
                                  return DateFormat(
                                    'MMM dd, yyyy',
                                  ).format(date); // Jul 15, 2025
                                } catch (e) {
                                  return dateString; // Parse na hole original string return korbe
                                }
                              }

                              return CustomTripCardWidget(
                                onTap: () {
                                  NavigationService.navigateToWithArgs(
                                    Routes.tripDetailsScreen,
                                    {'id': currentTrip?.id ?? ""},
                                  );
                                },
                                title: currentTrip?.tripName ?? "",
                                location: currentTrip?.destination ?? "",
                                dateRange:
                                    "${formatDate(currentTrip?.startDate.toString() ?? "")} - ${formatDate(currentTrip?.endDate.toString())}",
                                imageUrl: currentTrip?.image ?? "",
                                //"https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                                statusLabel: currentTrip?.status ?? "",
                              );
                            }
                            return Center(
                              child: Text(
                                "Current trip not found",
                                style: TextFontStyle.headline20w600c1A1A1AsfPro,
                                textAlign: TextAlign.center,
                              ),
                            );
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
                          itemCount: response.data?.length,
                          itemBuilder: (context, index) {
                            final currentTrip = response.data?[index];

                            if (response.data == null ||
                                response.data!.isEmpty) {
                              return Center(
                                child: Text(
                                  "Past trip not found",
                                  style:
                                      TextFontStyle.headline20w600c1A1A1AsfPro,
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }
                            if (currentTrip?.status == "past") {
                              String formatDate(String? dateString) {
                                if (dateString == null || dateString.isEmpty) {
                                  return "";
                                }

                                try {
                                  DateTime date = DateTime.parse(dateString);
                                  return DateFormat(
                                    'MMM dd, yyyy',
                                  ).format(date);
                                } catch (e) {
                                  return dateString;
                                }
                              }

                              return CustomTripCardWidget(
                                title: currentTrip?.tripName ?? "",
                                location: currentTrip?.destination ?? "",
                                dateRange:
                                    "${formatDate(currentTrip?.startDate.toString() ?? "")} - ${formatDate(currentTrip?.endDate.toString())}",
                                imageUrl: currentTrip?.image ?? "",
                                //"https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                                statusLabel: currentTrip?.status ?? "",
                              );
                            }
                            return Center(
                              child: Text(
                                "Past trip not found",
                                style: TextFontStyle.headline20w600c1A1A1AsfPro,
                                textAlign: TextAlign.center,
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
