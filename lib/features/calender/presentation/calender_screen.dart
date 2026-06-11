import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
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
  List<(DateTime, DateTime)> _tripRanges = [];

  String getSelectedDayString() {
    if (_selectedDay == null) return "";
    return "${_selectedDay!.year}-${_selectedDay!.month.toString().padLeft(2, '0')}-${_selectedDay!.day.toString().padLeft(2, '0')}";
  }

  @override
  void initState() {
    super.initState();
    calenderListRx.calender(date: getSelectedDayString());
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

  /// Extract unique trip ranges from bookings
  List<(DateTime, DateTime)> _buildTripRanges(List<Datum> bookings) {
    final Set<String> seen = {};
    final List<(DateTime, DateTime)> ranges = [];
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
        ranges.add((start, end));
      }
    }
    return ranges;
  }

  /// Whether a day falls inside any trip range (inclusive)
  bool _isInTripRange(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    for (final range in _tripRanges) {
      if (!d.isBefore(range.$1) && !d.isAfter(range.$2)) return true;
    }
    return false;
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
    bool isSelected,
  ) {
    final inRange = _isInTripRange(day);
    final isStart = inRange && _isRangeStart(day);
    final isEnd = inRange && _isRangeEnd(day);
    final hasBooking = _hasBooking(day);

    BorderRadius bandRadius;

    if (isStart && isEnd) {
      bandRadius = BorderRadius.circular(100.r);
    } else if (isStart) {
      bandRadius = BorderRadius.horizontal(left: Radius.circular(100.r));
    } else if (isEnd) {
      bandRadius = BorderRadius.horizontal(right: Radius.circular(100.r));
    } else {
      bandRadius = BorderRadius.zero;
    }

    return SizedBox.expand(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        decoration:
            inRange
                ? BoxDecoration(
                  color: AppColor.c2C57AA.withOpacity(0.2),
                  borderRadius: bandRadius,
                )
                : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${day.day}',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight:
                    isToday || isSelected ? FontWeight.w700 : FontWeight.w400,
                color:
                    isSelected || isToday ? AppColor.c2C57AA : AppColor.c1A1A1A,
              ),
            ),

            if (hasBooking) ...[
              SizedBox(height: 2.h),
              Container(
                width: 4.w,
                height: 4.w,
                decoration: BoxDecoration(
                  color: AppColor.c2C57AA,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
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
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(color: AppColor.c2C57AA),
              );
            }

            if (!snapshot.hasData) {
              return const SizedBox.shrink();
            }

            CalenderResponse response = snapshot.data;
            _bookingEvents = _groupBookingsByDate(response.data ?? []);
            _tripRanges = _buildTripRanges(response.data ?? []);

            final selectedBookings =
                _selectedDay == null ? [] : _getBookingsForDay(_selectedDay!);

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
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: focusedDay,
                    selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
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

                      selectedTextStyle: TextStyle(color: Colors.transparent),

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
                        final inRange = _isInTripRange(day);
                        final isStart = inRange && _isRangeStart(day);
                        final isEnd = inRange && _isRangeEnd(day);

                        BorderRadius bandRadius;

                        if (isStart && isEnd) {
                          bandRadius = BorderRadius.circular(20);
                        } else if (isStart) {
                          bandRadius = const BorderRadius.horizontal(
                            left: Radius.circular(20),
                          );
                        } else if (isEnd) {
                          bandRadius = const BorderRadius.horizontal(
                            right: Radius.circular(20),
                          );
                        } else {
                          bandRadius = BorderRadius.zero;
                        }

                        return SizedBox.expand(
                          child: Container(
                            decoration:
                                inRange
                                    ? BoxDecoration(
                                      color: AppColor.c2C57AA.withOpacity(0.20),
                                      borderRadius: bandRadius,
                                    )
                                    : null,
                            child: Center(
                              child: Text(
                                '${day.day}',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColor.cA0A4B8,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                /// -------- BOOKINGS LIST ----------
                UIHelper.verticalSpaceMediumLarge,

                if (_selectedDay != null && selectedBookings.isNotEmpty) ...[
                  Text(
                    selectedBookings.first.dateFormatted ?? '',
                    style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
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
                      final String timeDisplay = endTime != null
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
        ),
      ),
    );
  }
}
