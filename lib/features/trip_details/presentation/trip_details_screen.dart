import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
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

// NOTE: custom_Date_selected_widget.dart import removed — the date chip
// is now built inline below so we can show the full "Friday, July 10"
// style label instead of the short "Fri / 10" format.

class TripDetailsScreen extends StatefulWidget {
  final int id;
  final String title;
  const TripDetailsScreen({super.key, required this.id, required this.title});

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
    getBookingRx.clean();
    getTripDetailsRx.clean();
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
        title: CustomAppBarWidget(titile: widget.title),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: StreamBuilder(
          stream: getTripDetailsRx.getTripDetailsStream,
          builder: (context, snapshot) {
            final hasTripData =
                snapshot.hasData &&
                snapshot.data?.data != null &&
                snapshot.data?.data?.startDate != null &&
                snapshot.data?.data?.endDate != null;

            TripDetailsResponse? tripDetails =
                hasTripData ? snapshot.data : null;
            DateTime? startDate;
            DateTime? endDate;

            if (hasTripData) {
              startDate = tripDetails!.data!.startDate!;
              endDate = tripDetails.data!.endDate!;

              if (!datesInitialized) {
                dates = getDatesBetween(startDate, endDate);
                selectedDate = startDate;
                isSelectedDate = 0;
                datesInitialized = true;
              }
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section
                if (!hasTripData)
                  Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.r),
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 176.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 16.h,
                              bottom: 16.h,
                              left: 16.w,
                              right: 16.w,
                            ),
                            child: Container(
                              height: 24.h,
                              width: 180.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.r),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  CustomTripDetailsHeadWidget(
                    img: tripDetails?.data?.image ?? "",
                    tile: tripDetails?.data?.tripName ?? "",
                    onTap: () {
                      showEditTripDialog(
                        context: context,
                        id: tripDetails?.data?.id ?? 0,
                      );
                    },
                  ),
                UIHelper.verticalSpaceMedium,
                const CustomTripMemeberWidget(),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Bookings",
                  style: TextFontStyle.headline18w500c1A1A1AsfPro,
                ),
                UIHelper.verticalSpaceMedium,

                /// BOOKING LIST StreamBuilder
                StreamBuilder(
                  stream: getBookingRx.getBookingStream,
                  builder: (context, snap) {
                    final bookingData =
                        snap.hasData
                            ? (snap.data as BookingResponse).data ?? []
                            : [];

                    final isBookingLoading =
                        snap.connectionState == ConnectionState.waiting ||
                        !snap.hasData;

                    return Column(
                      children: [
                        if (!hasTripData)
                          // Date selector Shimmer while trip details load
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: SizedBox(
                              height: 74.h,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: 5,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.only(right: 8.w),
                                    child: Container(
                                      // widened a bit since chips now hold
                                      // two lines of text ("Friday" / "July 10")
                                      width: 88.w,
                                      height: 56.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            height: 74.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: dates.length,
                              itemBuilder: (context, index) {
                                final isSelected = index == isSelectedDate;

                                // ✅ Check if this date has any booking
                                final thisDate = DateTime(
                                  startDate!.year,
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
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 8.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            isSelected
                                                ? AppColor.c2C3E50
                                                : AppColor.cFFFFFF,
                                        borderRadius: BorderRadius.circular(
                                          14.r,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          // Full weekday name, e.g. "Friday"
                                          Text(
                                            DateFormat('EEEE').format(thisDate),
                                            style: TextFontStyle
                                                .headline14w400c52595FsfPro
                                                .copyWith(
                                                  color:
                                                      isSelected
                                                          ? AppColor.cFFFFFF
                                                          : AppColor.c52595F,
                                                ),
                                          ),
                                          SizedBox(height: 2.h),
                                          // Month + day, e.g. "July 10"
                                          Text(
                                            DateFormat(
                                              'MMMM d',
                                            ).format(thisDate),
                                            style: TextFontStyle
                                                .headline14w400c52595FsfPro
                                                .copyWith(
                                                  color:
                                                      isSelected
                                                          ? AppColor.cFFFFFF
                                                          : AppColor.c52595F,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          // ✅ Dot নিচে দেখাবে যদি booking থাকে
                                          if (hasBooking)
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: 4.h,
                                              ),
                                              child: Container(
                                                width: 5.w,
                                                height: 5.w,
                                                decoration: BoxDecoration(
                                                  color:
                                                      isSelected
                                                          ? AppColor.cFFFFFF
                                                          : AppColor.c2C3E50,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        if (hasTripData) ...[
                          UIHelper.verticalSpaceMedium,
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              DateFormat('EEEE, MMMM d').format(selectedDate),
                              style: TextFontStyle.headline16w500C9A9A9AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),
                          ),
                        ],
                        UIHelper.verticalSpaceMedium,

                        /// BOOKING LIST
                        if (isBookingLoading)
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Column(
                              children: List.generate(2, (index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 16.h),
                                  padding: EdgeInsets.all(16.sp),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                    borderRadius: BorderRadius.circular(14.r),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 32.w,
                                        height: 32.h,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                      ),
                                      UIHelper.horizontalSpaceSmall,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 16.h,
                                            width: 150.w,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                              color: Colors.white,
                                            ),
                                          ),
                                          UIHelper.verticalSpaceSmall,
                                          Row(
                                            children: [
                                              Container(
                                                width: 16.w,
                                                height: 16.h,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              SizedBox(width: 4.w),
                                              Container(
                                                height: 14.h,
                                                width: 80.w,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        4.r,
                                                      ),
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          )
                        else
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
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20.h,
                                  ),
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

                                  return CustomBookingCardTileWidget(
                                    title: data.bookingName ?? "",
                                    time:
                                        data.endTimeFormatted == null
                                            ? data.startTimeFormatted
                                            : "${data.startTimeFormatted} - ${data.endTimeFormatted}",
                                    confirmation: "${data.destination ?? ""}",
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
