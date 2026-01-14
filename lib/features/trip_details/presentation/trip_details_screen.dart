import 'dart:developer';

import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_Date_selected_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_booking_card_tile_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_trip_details_head_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class TripDetailsScreen extends StatefulWidget {
  final int id;
  const TripDetailsScreen({super.key, required this.id});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  List<String> participantImages = [
    'https://randomuser.me/api/portraits/women/44.jpg',
    'https://randomuser.me/api/portraits/men/32.jpg',
    'https://randomuser.me/api/portraits/women/68.jpg',
  ];
  // final List<Map<String, dynamic>> dates = List.generate(7, (index) {
  //   final date = DateTime.now().add(Duration(days: index));

  //   return {
  //     'day':
  //         ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][date.weekday % 7],
  //     'date': date.day.toString(),
  //   };
  // });
  List<Map<String, String>> dates = [];
  int isSelectedDate = 0;
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    // Trip details and booking fetch
    getTripDetailsRx.getTripDetails(id: widget.id);
    getBookingRx.getBooking(id: widget.id);
    getMemberListRx.getMember(id: widget.id);

    // Current month er shob din generate kora
    dates = getMonthDates();
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  DateTime? parseBookingDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      log("Error parsing date: $e");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    log("trip id is ???????${widget.id}");
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        backgroundColor: AppColor.cF9FAFB,
        automaticallyImplyLeading: false,
        title: CustomAppBarWidget(titile: 'Trip Details'),
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
              stream: getTripDetailsRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: CustomTripDetailsHeadWidget(
                      img:
                          "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                      tile: "Loading...",
                      onTap: () {},
                    ),
                  );
                } else if (snapShot.hasData) {
                  TripDetailsResponse tripDetails = snapShot.data;
                  return CustomTripDetailsHeadWidget(
                    img: tripDetails.data?.image ?? "",
                    //   "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                    tile: tripDetails.data?.tripName ?? "",
                    onTap: () async {
                      showLoadingDialog(context);
                      await Future.delayed(Duration(milliseconds: 500));
                      NavigationService.goBack;
                      showEditTripDialog(
                        context: context,
                        id: tripDetails.data?.id ?? 0,
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(16.h),

            Container(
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
                  Text(
                    "Trip Members",
                    style: TextFontStyle.headline18w500c1A1A1AsfPro,
                  ),
                  UIHelper.verticalSpace(12.h),
                  StreamBuilder(
                    stream: getMemberListRx.getBookingStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasData) {
                        final MemberListResponse response = snapshot.data;
                        final members = response.data ?? [];

                        final participantImages =
                            members
                                .where(
                                  (member) =>
                                      member.image != null &&
                                      member.image!.isNotEmpty,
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
                              spacing: 8.w,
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
                                            : participantImages
                                                .length, // Max 5 images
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

                                if (participantImages.isEmpty)
                                  CircleAvatar(
                                    radius: 16.r,
                                    backgroundColor: Colors.grey[300],
                                    child: Icon(Icons.person, size: 20.sp),
                                  ),

                                UIHelper.horizontalSpace(8.w),

                                // Dynamic names
                                Expanded(
                                  child: Text(
                                    namesText.isNotEmpty
                                        ? namesText
                                        : "No participants",
                                    style: TextFontStyle
                                        .headline16w400c52595FsfPro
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
            ),

            UIHelper.verticalSpace(28.h),
            Text("Bookings", style: TextFontStyle.headline18w500c1A1A1AsfPro),
            UIHelper.verticalSpace(16.h),

            SizedBox(
              height: 75.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  final dateItem = dates[index];
                  final isSelected = index == isSelectedDate;

                  return Padding(
                    padding: EdgeInsets.only(right: 11.w),
                    child: GestureDetector(
                      onTap: () {
                        final newDate = DateTime(
                          DateTime.now().year,
                          DateTime.now().month,
                          int.parse(dateItem['date']!), // current selected date
                        );

                        setState(() {
                          isSelectedDate = index;
                          selectedDate = newDate;
                        });

                        // Uncomment and implement your data fetching
                        // fetchData(newDate);
                      },
                      child: CustomDateSelected(
                        day: dateItem['day']!,
                        date: dateItem['date']!,
                        backgroundColor:
                            isSelected ? AppColor.c2C3E50 : AppColor.cFFFFFF,
                        textStyle:
                            isSelectedDate == index
                                ? TextFontStyle.headline14w400c52595FsfPro
                                    .copyWith(color: AppColor.cFFFFFF)
                                : TextFontStyle.headline14w400c52595FsfPro,
                        dayStytle:
                            isSelected
                                ? TextFontStyle.headline14w400c52595FsfPro
                                    .copyWith(color: AppColor.cFFFFFF)
                                : TextFontStyle.headline14w400c52595FsfPro,
                      ),
                    ),
                  );
                },
              ),
            ),

            UIHelper.verticalSpace(14.h),
            Text(
              "${dates[isSelectedDate]['day']}, December ${dates[isSelectedDate]['date']}",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),

            UIHelper.verticalSpace(16.h),
            StreamBuilder(
              stream: getBookingRx.getBookingStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  BookingResponse response = snapShot.data;
                  final filteredBookings =
                      response.data!.where((booking) {
                        // Assuming your booking model has a 'date' or 'bookingDate' field
                        // Adjust the field name based on your actual model
                        final bookingDate = booking.date;

                        if (bookingDate == null) return false;

                        return isSameDay(bookingDate, selectedDate);
                      }).toList();

                  if (filteredBookings.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(20.h),
                        child: Image.asset(Assets.images.noBooking.path),
                      ),
                    );
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: response.data?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?[index];
                      String formatTime(String time) {
                        if (time.isEmpty) return "";

                        final parsedTime = DateFormat("HH:mm:ss").parse(time);
                        return DateFormat("HH:mm").format(parsedTime);
                      }

                      if (response.data == null || response.data!.isEmpty) {
                        return Image.asset(Assets.images.noBooking.path);
                      }

                      return CustomBookingCardTileWidget(
                        title: data?.bookingName ?? "",
                        time:
                            "${formatTime(data?.startTime ?? "")} - ${formatTime(data?.endTime ?? "")}",

                        confirmation: data?.confirmationNumber ?? "",
                        iconPath: Assets.icons.planIcon,
                        onTap: () {
                          NavigationService.navigateToWithArgs(
                            Routes.bookingCardDetailsScreen,
                            {
                              'titile': data?.bookingName ?? "",
                              'id': data?.id ?? '',
                            },
                          );
                        },
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () async {
          //  showPickImageBottomSheet(context, imagePath);
          //  showEditTripDialog(context: context);
          showLoadingDialog(context);
          await Future.delayed(Duration(milliseconds: 500));
          NavigationService.goBack;
          showAddbookingDialog(context: context, id: widget.id);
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

  List<Map<String, String>> getMonthDates() {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    final lastDayOfMonth = DateTime(
      now.year,
      now.month + 1,
      0,
    ); // last day of current month

    List<Map<String, String>> dates = [];

    for (int i = 0; i < lastDayOfMonth.day; i++) {
      final currentDate = firstDayOfMonth.add(Duration(days: i));
      final dayName = getDayName(currentDate.weekday);

      dates.add({'day': dayName, 'date': currentDate.day.toString()});
    }

    return dates;
  }

  String getDayName(int weekday) {
    switch (weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }
}
