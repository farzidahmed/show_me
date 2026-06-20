import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart'
    as tr;
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_booking_card_tile_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:table_calendar/table_calendar.dart';

class CalenderScreen extends StatefulWidget {
  const CalenderScreen({super.key});

  @override
  State<CalenderScreen> createState() => _CalenderScreenState();
}

class _CalenderScreenState extends State<CalenderScreen> {
  DateTime focusedDay = DateTime.now();
  DateTime? _selectedDay;

  /// API bookings grouped by date
  Map<DateTime, List<Datum>> _bookingEvents = {};

  /// Trip date ranges extracted from bookings
  List<(DateTime, DateTime, String)> _tripRanges = [];

  String getSelectedDayString() {
    if (_selectedDay == null) return "";
    return "${_selectedDay!.year}-${_selectedDay!.month.toString().padLeft(2, '0')}-${_selectedDay!.day.toString().padLeft(2, '0')}";
  }

  @override
  void initState() {
    super.initState();
    calenderListRx.calender(date: getSelectedDayString());
    // Fetch trips to ensure they are highlighted on the calendar
    getTripRx.getTrip(status: "current");
    getTripRx.getTrip(status: "upcoming");
    getTripRx.getTrip(status: "past");
  }

  /// group API bookings by date
  Map<DateTime, List<Datum>> _groupBookingsByDate(List<Datum> bookings) {
    final Map<DateTime, List<Datum>> data = {};

    for (final booking in bookings) {
      if (booking.date == null) continue;

      final key = DateTime(
        booking.date!.year,
        booking.date!.month,
        booking.date!.day,
      );

      data.putIfAbsent(key, () => []);
      data[key]!.add(booking);
    }
    return data;
  }

  /// bookings for selected day
  List<Datum> _getBookingsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return _bookingEvents[key] ?? [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      this.focusedDay = focusedDay;
    });
  }

  /// Extract unique trip ranges from bookings (fallback)
  List<(DateTime, DateTime, String)> _buildTripRanges(List<Datum> bookings) {
    final Set<String> seen = {};
    final List<(DateTime, DateTime, String)> ranges = [];
    for (final b in bookings) {
      if (b.tripStartDate == null || b.tripEndDate == null) continue;
      final start = DateTime(
        b.tripStartDate!.year,
        b.tripStartDate!.month,
        b.tripStartDate!.day,
      );
      final end = DateTime(
        b.tripEndDate!.year,
        b.tripEndDate!.month,
        b.tripEndDate!.day,
      );
      final key =
          '${start.millisecondsSinceEpoch}_${end.millisecondsSinceEpoch}';
      if (!seen.contains(key)) {
        seen.add(key);
        ranges.add((start, end, b.tripName ?? "Trip"));
      }
    }
    return ranges;
  }

  /// Extract unique trip ranges from Trips
  List<(DateTime, DateTime, String)> _buildTripRangesFromTrips(
    List<tr.Datum> trips,
  ) {
    final Set<String> seen = {};
    final List<(DateTime, DateTime, String)> ranges = [];
    for (final b in trips) {
      if (b.startDate == null || b.endDate == null) continue;
      final start = DateTime(
        b.startDate!.year,
        b.startDate!.month,
        b.startDate!.day,
      );
      final end = DateTime(b.endDate!.year, b.endDate!.month, b.endDate!.day);
      final key =
          '${start.millisecondsSinceEpoch}_${end.millisecondsSinceEpoch}';
      if (!seen.contains(key)) {
        seen.add(key);
        ranges.add((start, end, b.tripName ?? "Trip"));
      }
    }
    return ranges;
  }

  (DateTime, DateTime, String)? _getTripRangeForDay(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    for (final range in _tripRanges) {
      if (!d.isBefore(range.$1) && !d.isAfter(range.$2)) return range;
    }
    return null;
  }

  /// Whether a day falls inside any trip range (inclusive)
  bool _isInTripRange(DateTime day) {
    return _getTripRangeForDay(day) != null;
  }

  /// Whether a day is the START of a trip range
  bool _isRangeStart(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    for (final range in _tripRanges) {
      if (d.isAtSameMomentAs(range.$1)) return true;
    }
    return false;
  }

  /// Whether a day is the END of a trip range
  bool _isRangeEnd(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    for (final range in _tripRanges) {
      if (d.isAtSameMomentAs(range.$2)) return true;
    }
    return false;
  }

  /// Whether a day has a booking dot
  bool _hasBooking(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return (_bookingEvents[key]?.isNotEmpty) ?? false;
  }

  /// Builds the custom day cell with range band + optional booking dot
  Widget _buildDayCell(
    BuildContext context,
    DateTime day,
    bool isToday,
    bool isSelected, {
    bool isOutside = false,
  }) {
    final tripInfo = _getTripRangeForDay(day);
    final inRange = tripInfo != null;
    final isStart = inRange && _isRangeStart(day);
    final isEnd = inRange && _isRangeEnd(day);
    final hasBooking = _hasBooking(day);

    BorderRadius bandRadius;

    if (isStart && isEnd) {
      bandRadius = BorderRadius.circular(6.r);
    } else if (isStart) {
      bandRadius = BorderRadius.horizontal(left: Radius.circular(6.r));
    } else if (isEnd) {
      bandRadius = BorderRadius.horizontal(right: Radius.circular(6.r));
    } else {
      bandRadius = BorderRadius.zero;
    }

    bool isSegmentEndForText = false;
    String tripName = "";
    int segmentLength = 1;

    if (inRange) {
      tripName = tripInfo.$3;
      final tripStart = tripInfo.$1;
      final tripEnd = tripInfo.$2;

      final startOfWeek = day.subtract(Duration(days: day.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));

      final segmentStart =
          tripStart.isAfter(startOfWeek) ? tripStart : startOfWeek;
      final segmentEnd = tripEnd.isBefore(endOfWeek) ? tripEnd : endOfWeek;

      segmentLength = segmentEnd.difference(segmentStart).inDays + 1;

      if (day.year == segmentEnd.year &&
          day.month == segmentEnd.month &&
          day.day == segmentEnd.day) {
        isSegmentEndForText = true;
      }
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Day number
              Container(
                width: 32.w,
                height: 32.w,
                decoration:
                    isSelected
                        ? BoxDecoration(
                          color: AppColor.c2C3E50,
                          shape: BoxShape.circle,
                        )
                        : null,
                alignment: Alignment.center,
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight:
                        isToday || isSelected
                            ? FontWeight.w700
                            : FontWeight.w400,
                    color:
                        isOutside
                            ? AppColor.cA0A4B8
                            : (isSelected
                                ? AppColor.cFFFFFF
                                : (isToday
                                    ? AppColor.c2C57AA
                                    : AppColor.c1A1A1A)),
                  ),
                ),
              ),

              // The Pill
              if (inRange)
                Container(
                  height: 20.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColor.cF0F9FF,
                    borderRadius: bandRadius,
                    // border: Border(
                    //   top: BorderSide(color: AppColor.cD9F2FF),
                    //   bottom: BorderSide(color: AppColor.cD9F2FF),
                    //   left:
                    //       isStart
                    //           ? BorderSide.none
                    //           : BorderSide(color: AppColor.cD9F2FF),
                    //   right:
                    //       isEnd
                    //           ? BorderSide.none
                    //           : BorderSide(color: AppColor.cD9F2FF),
                    // ),
                  ),
                  alignment: Alignment.center,
                  child:
                      isSegmentEndForText
                          ? OverflowBox(
                            maxWidth: constraints.maxWidth * segmentLength,
                            minWidth: constraints.maxWidth * segmentLength,
                            alignment: Alignment.centerRight,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                tripName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextFontStyle.headline12w400c6C757DsfPro
                                    .copyWith(color: AppColor.c212B36),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                          : null,
                )
              else if (hasBooking)
                Container(
                  height: 20.h,
                  alignment: Alignment.center,
                  child: Container(
                    width: 4.w,
                    height: 4.w,
                    decoration: BoxDecoration(
                      color: AppColor.c2C57AA,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              else
                SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "Calendar",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: StreamBuilder(
          stream: calenderListRx.getTripDetailsStream,
          builder: (context, snapshot) {
            return StreamBuilder(
              stream: getTripRx.getTripStream,
              builder: (context, tripSnapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    tripSnapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColor.c2C57AA),
                  );
                }

                if (snapshot.hasData && snapshot.data != null) {
                  CalenderResponse response = snapshot.data;
                  _bookingEvents = _groupBookingsByDate(response.data ?? []);
                } else {
                  _bookingEvents = {};
                }

                if (tripSnapshot.hasData && tripSnapshot.data != null) {
                  tr.GetTripResponse tripResponse = tripSnapshot.data;
                  _tripRanges = _buildTripRangesFromTrips(
                    tripResponse.data ?? [],
                  );
                } else if (snapshot.hasData && snapshot.data != null) {
                  CalenderResponse response = snapshot.data;
                  _tripRanges = _buildTripRanges(response.data ?? []);
                } else {
                  _tripRanges = [];
                }

                final selectedBookings =
                    _selectedDay == null
                        ? []
                        : _getBookingsForDay(_selectedDay!);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// -------- CALENDAR ----------
                    Container(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      // height: 392.h,
                      padding: EdgeInsets.all(24.sp),
                      decoration: BoxDecoration(
                        color: AppColor.cFFFFFF,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: TableCalendar(
                        rowHeight: 68.h,
                        firstDay: DateTime.utc(2020, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        focusedDay: focusedDay,
                        selectedDayPredicate:
                            (day) => isSameDay(day, _selectedDay),
                        startingDayOfWeek: StartingDayOfWeek.monday,
                        calendarFormat: CalendarFormat.month,
                        onDaySelected: _onDaySelected,

                        /// keep eventLoader so table_calendar knows events exist
                        eventLoader: (day) {
                          final key = DateTime(day.year, day.month, day.day);
                          return _bookingEvents[key] ?? [];
                        },

                        headerStyle: HeaderStyle(
                          titleCentered: true,
                          formatButtonVisible: false,
                          titleTextStyle: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.c1A1A1A,
                          ),
                        ),

                        daysOfWeekStyle: DaysOfWeekStyle(
                          weekdayStyle: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.c454F5B,
                          ),
                          weekendStyle: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.c2C57AA,
                          ),
                        ),

                        calendarStyle: const CalendarStyle(
                          cellMargin: EdgeInsets.zero,
                          cellPadding: EdgeInsets.zero,

                          todayDecoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),

                          todayTextStyle: TextStyle(color: Colors.transparent),

                          selectedDecoration: BoxDecoration(
                            color: Colors.transparent,
                            // shape: BoxShape.rectangle,
                          ),

                          selectedTextStyle: TextStyle(
                            color: Colors.transparent,
                          ),

                          markerDecoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                        ),

                        calendarBuilders: CalendarBuilders(
                          /// Default days
                          defaultBuilder: (context, day, focusedDay) {
                            return _buildDayCell(context, day, false, false);
                          },

                          /// Today
                          todayBuilder: (context, day, focusedDay) {
                            return _buildDayCell(context, day, true, false);
                          },

                          /// Selected day
                          selectedBuilder: (context, day, focusedDay) {
                            return _buildDayCell(
                              context,
                              day,
                              isSameDay(day, DateTime.now()),
                              true,
                            );
                          },

                          /// Outside-month days (greyed)
                          outsideBuilder: (context, day, focusedDay) {
                            return _buildDayCell(
                              context,
                              day,
                              false,
                              false,
                              isOutside: true,
                            );
                          },
                        ),
                      ),
                    ),

                    /// -------- BOOKINGS LIST ----------
                    UIHelper.verticalSpaceMediumLarge,

                    if (_selectedDay != null &&
                        selectedBookings.isNotEmpty) ...[
                      Text(
                        selectedBookings.first.dateFormatted ?? '',
                        style: TextFontStyle.headline16w600C9A9A9AsfPro
                            .copyWith(color: AppColor.c1A1A1A),
                      ),
                      UIHelper.verticalSpaceMedium,

                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: selectedBookings.length,
                        itemBuilder: (context, index) {
                          final booking = selectedBookings[index];

                          // DESIGN DOC FIX — Issue #10 (time guard):
                          // Previously, if endTimeFormatted was null the display would be
                          // "3:50 PM - null". Per spec, show only the start time when
                          // end time is absent (no dash, no "null" string).
                          final String startTime =
                              booking.startTimeFormatted ?? '';
                          final String? endTime =
                              (booking.endTimeFormatted != null &&
                                      booking.endTimeFormatted!.isNotEmpty)
                                  ? booking.endTimeFormatted
                                  : null;
                          final String timeDisplay =
                              endTime != null
                                  ? '$startTime - $endTime'
                                  : startTime;

                          // DESIGN DOC FIX — Issue #10 (confirmation guard):
                          // Previously rendered as "Confirmation: null" when the field
                          // was absent. Per spec the entire Confirmation row must be
                          // hidden when the value is null or an empty string.
                          final String? confirmationNumber =
                              (booking.confirmationNumber != null &&
                                      booking.confirmationNumber!.isNotEmpty)
                                  ? 'Confirmation: ${booking.confirmationNumber}'
                                  : null;

                          return CustomBookingCardTileWidget(
                            title: booking.bookingName ?? '',
                            time: timeDisplay,
                            // Pass empty string when confirmation is absent so the
                            // widget renders nothing — the tile widget already skips
                            // empty confirmation strings.
                            confirmation: confirmationNumber ?? '',
                            iconPath: Assets.icons.planIcon,
                            onTap: () {
                              log("booking title :${booking.bookingName}");
                              log("booking id :${booking.id}");

                              NavigationService.navigateToWithArgs(
                                Routes.bookingCardDetailsScreen,
                                {
                                  'titile': booking.bookingName ?? "",
                                  'id': booking.id,
                                },
                              );
                            },
                          );
                        },
                      ),
                    ] else if (_selectedDay != null) ...[
                      Text(
                        'No bookings for this date',
                        style: TextFontStyle.headline12w400c6C757DsfPro,
                      ),
                    ],
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
