import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_Date_selected_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_add_booking_button_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_booking_card_tile_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_trip_details_head_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_trip_member_widget.dart';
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
  List<Map<String, String>> dates = [];
  int isSelectedDate = 0;
  DateTime selectedDate = DateTime.now();
  bool datesInitialized = false;

  @override
  void initState() {
    super.initState();
    getBookingRx.getBooking(id: widget.id);
    getTripDetailsRx.getTripDetails(id: widget.id);

    getMemberListRx.getMember(id: widget.id);
  }

  Set<String> bookingDates = {};
  bool isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  List<Map<String, String>> getDatesBetween(DateTime start, DateTime end) {
    List<Map<String, String>> list = [];

    for (
      DateTime date = start;
      !date.isAfter(end);
      date = date.add(const Duration(days: 1))
    ) {
      list.add({
        'day': DateFormat('EEE').format(date),
        'date': date.day.toString(),
      });
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        backgroundColor: AppColor.cF9FAFB,
        automaticallyImplyLeading: false,
        title: const CustomAppBarWidget(titile: 'Trip Details'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: StreamBuilder(
          stream: getTripDetailsRx.getTripDetailsStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: CustomTripDetailsHeadWidget(
                  img: "",
                  tile: "Loading...",
                  onTap: () {},
                ),
              );
            }

            if (!snapshot.hasData) return const SizedBox();

            TripDetailsResponse tripDetails = snapshot.data;

            final startDate = DateTime.parse(
              tripDetails.data!.startDate.toString(),
            );
            final endDate = DateTime.parse(
              tripDetails.data!.endDate.toString(),
            );

            if (!datesInitialized) {
              dates = getDatesBetween(startDate, endDate);
              selectedDate = startDate;
              isSelectedDate = 0;
              datesInitialized = true;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTripDetailsHeadWidget(
                  img: tripDetails.data?.image ?? "",
                  tile: tripDetails.data?.tripName ?? "",
                  onTap: () {
                    showEditTripDialog(
                      context: context,
                      id: tripDetails.data?.id ?? 0,
                    );
                  },
                ),
                UIHelper.verticalSpaceMedium,
                const CustomTripMemeberWidget(),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMediumLarge,
                Text(
                  "Bookings",
                  style: TextFontStyle.headline14w500c1A1A1AsfPro,
                ),
                UIHelper.verticalSpaceMedium,

                /// DATE LIST
                // SizedBox(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                //   height: 72.h,
                //   child: ListView.builder(
                //     scrollDirection: Axis.horizontal,
                //     itemCount: dates.length,
                //     itemBuilder: (context, index) {
                //       final isSelected = index == isSelectedDate;
                //       return Padding(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                //         padding: EdgeInsets.only(right: 8.w),
                //         child: GestureDetector(
                //           onTap: () {
                //             setState(() {
                //               isSelectedDate = index;
                //               selectedDate = DateTime(
                //                 startDate.year,
                //                 startDate.month,
                //                 int.parse(dates[index]['date']!),
                //               );
                //             });
                //           },
                //           child: CustomDateSelected(
                //             day: dates[index]['day']!,
                //             date: dates[index]['date']!,
                //             backgroundColor:
                //                 isSelected
                //                     ? AppColor.c2C3E50
                //                     : AppColor.cFFFFFF,
                //             textStyle: TextFontStyle.headline14w400c52595FsfPro
                //                 .copyWith(
                //                   color:
                //                       isSelected
                //                           ? AppColor.cFFFFFF
                //                           : AppColor.c52595F,
                //                 ),
                //             dayStytle: TextFontStyle.headline14w400c52595FsfPro
                //                 .copyWith(
                //                   color:
                //                       isSelected
                //                           ? AppColor.cFFFFFF
                //                           : AppColor.c52595F,
                //                 ),
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                // ),

                // UIHelper.verticalSpaceMedium,

                /// BOOKING LIST
                StreamBuilder(
                  stream: getBookingRx.getBookingStream,
                  builder: (context, snap) {
                    final bookingData =
                        snap.hasData
                            ? (snap.data as BookingResponse).data ?? []
                            : [];

                    return Column(
                      children: [
                        SizedBox(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          height: 72.h,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: dates.length,
                            itemBuilder: (context, index) {
                              final isSelected = index == isSelectedDate;

                              // ✅ Check if this date has any booking
                              final thisDate = DateTime(
                                startDate.year,
                                startDate.month,
                                int.parse(dates[index]['date']!),
                              );
                              final hasBooking = bookingData.any(
                                (b) =>
                                    b.startDate != null &&
                                    isSameDay(b.startDate!, thisDate),
                              );

                              return Padding(
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                padding: EdgeInsets.only(right: 8.w),
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSelectedDate = index;
                                      selectedDate = thisDate;
                                    });
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CustomDateSelected(
                                        day: dates[index]['day']!,
                                        date: dates[index]['date']!,
                                        backgroundColor:
                                            isSelected
                                                ? AppColor.c2C3E50
                                                : AppColor.cFFFFFF,
                                        textStyle: TextFontStyle
                                            .headline14w400c52595FsfPro
                                            .copyWith(
                                              color:
                                                  isSelected
                                                      ? AppColor.cFFFFFF
                                                      : AppColor.c52595F,
                                            ),
                                        dayStytle: TextFontStyle
                                            .headline14w400c52595FsfPro
                                            .copyWith(
                                              color:
                                                  isSelected
                                                      ? AppColor.cFFFFFF
                                                      : AppColor.c52595F,
                                            ),
                                      ),

                                      // ✅ Dot নিচে দেখাবে যদি booking থাকে
                                      SizedBox(height: 4.h),
                                      Container(
                                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                        width: 8.w,
                                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                        height: 8.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color:
                                              hasBooking
                                                  ? AppColor
                                                      .c2C3E50 // dot color
                                                  : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        UIHelper.verticalSpaceMedium,

                        /// BOOKING LIST
                        if (snap.hasData)
                          Builder(
                            builder: (context) {
                              final filtered =
                                  bookingData
                                      .where(
                                        (b) =>
                                            b.startDate != null &&
                                            isSameDay(
                                              b.startDate!,
                                              selectedDate,
                                            ),
                                      )
                                      .toList();

                              if (filtered.isEmpty) {
                                return Padding(
                                  padding: EdgeInsets.all(20.h),
                                  child: Image.asset(
                                    Assets.images.noBooking.path,
                                  ),
                                );
                              }

                              return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: filtered.length,
                                itemBuilder: (context, index) {
                                  final data = filtered[index];

                                  String formatTime(String time) {
                                    if (time.isEmpty) return "";
                                    return DateFormat("HH:mm").format(
                                      DateFormat("HH:mm:ss").parse(time),
                                    );
                                  }

                                  return CustomBookingCardTileWidget(
                                    title: data.bookingName ?? "",
                                    time:
                                        data.endTimeFormatted == null
                                            ? data.startTimeFormatted
                                            : "${data.startTimeFormatted} - ${data.endTimeFormatted}",
                                    confirmation:
                                        "Location : ${data.destination ?? ""}",
                                    iconPath: data.icon ?? "",
                                    onTap: () {
                                      NavigationService.navigateToWithArgs(
                                        Routes.bookingCardDetailsScreen,
                                        {
                                          'titile': data.bookingName ?? "",
                                          'id': data.id,
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: CustomAddBookingButtonWidget(
        onTap: () {
          showAddbookingDialog(context: context, id: widget.id);
        },
      ),
    );
  }
}
