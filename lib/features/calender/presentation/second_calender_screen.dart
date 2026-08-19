import 'dart:developer';
import 'dart:math' as math;

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart'
    as tr;
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_booking_card_tile_widget.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class _WeekTripSegment {
  final int startIndex;
  final int endIndex;
  final String tripName;
  final BorderRadius borderRadius;
  final int trackIndex;

  _WeekTripSegment({
    required this.startIndex,
    required this.endIndex,
    required this.tripName,
    required this.borderRadius,
    required this.trackIndex,
  });
}

class SecondCalenderScreen extends StatefulWidget {
  const SecondCalenderScreen({super.key});

  @override
  State<SecondCalenderScreen> createState() => _SecondCalenderScreenState();
}

class _SecondCalenderScreenState extends State<SecondCalenderScreen> {
  DateTime focusedDay = DateTime.now();
  DateTime? _selectedDay;

  /// API bookings grouped by date
  Map<DateTime, List<Datum>> _bookingEvents = {};

  /// Trip date ranges extracted from bookings / trips
  List<(DateTime, DateTime, String)> _tripRanges = [];

  String getSelectedDayString() {
    if (_selectedDay == null) return "";
    return "${_selectedDay!.year}-${_selectedDay!.month.toString().padLeft(2, '0')}-${_selectedDay!.day.toString().padLeft(2, '0')}";
  }

  @override
  void initState() {
    super.initState();
    calenderListRx.calender(date: getSelectedDayString());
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

  void _onDaySelected(DateTime selectedDay) {
    setState(() {
      _selectedDay = selectedDay;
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
          '${start.millisecondsSinceEpoch}_${end.millisecondsSinceEpoch}_${b.tripName}';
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
          '${start.millisecondsSinceEpoch}_${end.millisecondsSinceEpoch}_${b.tripName}';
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
      final start = DateTime(range.$1.year, range.$1.month, range.$1.day);
      final end = DateTime(range.$2.year, range.$2.month, range.$2.day);
      if (!d.isBefore(start) && !d.isAfter(end)) return range;
    }
    return null;
  }

  bool _hasBooking(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return (_bookingEvents[key]?.isNotEmpty) ?? false;
  }

  /// Returns 7-day lists (weeks) for the month containing [focused]
  List<List<DateTime>> _buildMonthWeeks(DateTime focused) {
    final firstOfMonth = DateTime(focused.year, focused.month, 1);
    final daysInMonth = DateUtils.getDaysInMonth(focused.year, focused.month);
    final lastOfMonth = DateTime(focused.year, focused.month, daysInMonth);

    // Monday-based start offset (1=Mon, 7=Sun)
    final startOffset = firstOfMonth.weekday - 1;
    final startDate = firstOfMonth.subtract(Duration(days: startOffset));

    final List<List<DateTime>> weeks = [];
    DateTime current = startDate;

    while (current.isBefore(lastOfMonth) || current.month == focused.month) {
      final List<DateTime> week = [];
      for (int i = 0; i < 7; i++) {
        week.add(current);
        current = current.add(const Duration(days: 1));
      }
      weeks.add(week);
      if (current.month != focused.month && current.isAfter(lastOfMonth)) {
        break;
      }
    }
    return weeks;
  }

  bool _isSameDay(DateTime? a, DateTime b) {
    if (a == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Calculates all trip segments for a week, allocating overlapping trips to stacked tracks
  List<_WeekTripSegment> _getWeekTripSegments(List<DateTime> week) {
    final List<_WeekTripSegment> segments = [];
    final List<List<int>> trackEndIndices = [];

    // Find all trip ranges overlapping with this week
    final List<(DateTime, DateTime, String)> overlappingTrips = [];
    for (final trip in _tripRanges) {
      final tripStart = DateTime(trip.$1.year, trip.$1.month, trip.$1.day);
      final tripEnd = DateTime(trip.$2.year, trip.$2.month, trip.$2.day);

      bool overlapsWeek = false;
      for (int i = 0; i < 7; i++) {
        final day = week[i];
        if (day.month == focusedDay.month) {
          final d = DateTime(day.year, day.month, day.day);
          if (!d.isBefore(tripStart) && !d.isAfter(tripEnd)) {
            overlapsWeek = true;
            break;
          }
        }
      }
      if (overlapsWeek) {
        overlappingTrips.add(trip);
      }
    }

    // Sort by start date, then longest duration
    overlappingTrips.sort((a, b) {
      final startA = DateTime(a.$1.year, a.$1.month, a.$1.day);
      final startB = DateTime(b.$1.year, b.$1.month, b.$1.day);
      final comp = startA.compareTo(startB);
      if (comp != 0) return comp;
      final durA = a.$2.difference(a.$1).inDays;
      final durB = b.$2.difference(b.$1).inDays;
      return durB.compareTo(durA);
    });

    for (final trip in overlappingTrips) {
      final tripStartNorm = DateTime(trip.$1.year, trip.$1.month, trip.$1.day);
      final tripEndNorm = DateTime(trip.$2.year, trip.$2.month, trip.$2.day);

      int? startIdx;
      int? endIdx;

      for (int i = 0; i < 7; i++) {
        final day = week[i];
        if (day.month == focusedDay.month) {
          final d = DateTime(day.year, day.month, day.day);
          if (!d.isBefore(tripStartNorm) && !d.isAfter(tripEndNorm)) {
            startIdx ??= i;
            endIdx = i;
          }
        }
      }

      if (startIdx == null || endIdx == null) continue;

      final startDay = DateTime(
        week[startIdx].year,
        week[startIdx].month,
        week[startIdx].day,
      );
      final endDay = DateTime(
        week[endIdx].year,
        week[endIdx].month,
        week[endIdx].day,
      );

      final bool isRealStart = startDay.isAtSameMomentAs(tripStartNorm);
      final bool isRealEnd = endDay.isAtSameMomentAs(tripEndNorm);

      BorderRadius radius;
      if (isRealStart && isRealEnd) {
        radius = BorderRadius.circular(4.r);
      } else if (isRealStart) {
        radius = BorderRadius.horizontal(left: Radius.circular(4.r));
      } else if (isRealEnd) {
        radius = BorderRadius.horizontal(right: Radius.circular(4.r));
      } else {
        radius = BorderRadius.zero;
      }

      // Assign to first available track level
      int assignedTrack = 0;
      while (assignedTrack < trackEndIndices.length) {
        final lastEnd = trackEndIndices[assignedTrack].last;
        if (startIdx > lastEnd) {
          break;
        }
        assignedTrack++;
      }

      if (assignedTrack >= trackEndIndices.length) {
        trackEndIndices.add([]);
      }
      trackEndIndices[assignedTrack].add(endIdx);

      segments.add(
        _WeekTripSegment(
          startIndex: startIdx,
          endIndex: endIdx,
          tripName: trip.$3,
          borderRadius: radius,
          trackIndex: assignedTrack,
        ),
      );
    }

    return segments;
  }

  /// Custom day cell widget
  Widget _buildDayCell(
    BuildContext context,
    DateTime day, {
    required bool isCurrentMonth,
  }) {
    if (!isCurrentMonth) {
      return const SizedBox.shrink();
    }

    final isToday = _isSameDay(DateTime.now(), day);
    final isSelected = _isSameDay(_selectedDay, day);
    final hasBooking = _hasBooking(day);

    return GestureDetector(
      onTap: () => _onDaySelected(day),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsets.zero,
        alignment: Alignment.topCenter,
        padding: EdgeInsets.only(top: 2.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Day number
            Container(
              width: 22.w,
              height: 22.w,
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
                  fontSize: 12.sp,
                  fontWeight:
                      isToday || isSelected ? FontWeight.w700 : FontWeight.w400,
                  color:
                      isSelected
                          ? AppColor.cFFFFFF
                          : (isToday ? AppColor.c2C57AA : AppColor.c1A1A1A),
                ),
              ),
            ),

            if (hasBooking) ...[
              SizedBox(height: 2.h),
              Container(
                width: 5.w,
                height: 5.w,
                decoration: const BoxDecoration(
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

  /// Builds a week row with day cells and overlaid trip bars
  Widget _buildWeekRow(BuildContext context, List<DateTime> week) {
    final List<_WeekTripSegment> segments = _getWeekTripSegments(week);
    final int maxTracks =
        segments.isEmpty
            ? 0
            : (segments.map((s) => s.trackIndex).reduce(math.max) + 1);

    // Height expands dynamically per track: 36.h for 0 tracks, 56.h for 1 track, 76.h for 2 tracks...
    final double weekRowHeight =
        maxTracks == 0 ? 36.h : 36.h + (maxTracks * 20.h);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double dayWidth = constraints.maxWidth / 7;

        return SizedBox(
          height: weekRowHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // 1. Day Cells Row
              Row(
                children: [
                  for (final day in week)
                    Expanded(
                      child: _buildDayCell(
                        context,
                        day,
                        isCurrentMonth: day.month == focusedDay.month,
                      ),
                    ),
                ],
              ),

              // 2. Overlaid Multi-Track Trip Pill Bars
              for (final seg in segments) ...[
                Positioned(
                  left: seg.startIndex * dayWidth,
                  width: (seg.endIndex - seg.startIndex + 1) * dayWidth,
                  top: 36.h + (seg.trackIndex * 20.h),
                  height: 18.h,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.cF0F9FF,
                      borderRadius: seg.borderRadius,
                    ),
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Text(
                        seg.tripName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextFontStyle.headline12w400c6C757DsfPro
                            .copyWith(
                              color: AppColor.c212B36,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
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

                final weeks = _buildMonthWeeks(focusedDay);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// -------- CUSTOM CALENDAR CARD ----------
                    Container(
                      padding: EdgeInsets.all(16.sp),
                      decoration: BoxDecoration(
                        color: AppColor.cFFFFFF,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// Header (Month Title + Navigation Arrows)
                          Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      focusedDay = DateTime(
                                        focusedDay.year,
                                        focusedDay.month - 1,
                                        1,
                                      );
                                    });
                                  },
                                  icon: Icon(
                                    Icons.chevron_left,
                                    color: AppColor.c2C57AA,
                                    size: 24.sp,
                                  ),
                                ),
                                Text(
                                  DateFormat.yMMMM().format(focusedDay),
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.c1A1A1A,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      focusedDay = DateTime(
                                        focusedDay.year,
                                        focusedDay.month + 1,
                                        1,
                                      );
                                    });
                                  },
                                  icon: Icon(
                                    Icons.chevron_right,
                                    color: AppColor.c2C57AA,
                                    size: 24.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// Days of Week Header (Mon ... Sun)
                          Padding(
                            padding: EdgeInsets.only(bottom: 4.h),
                            child: Row(
                              children: [
                                for (int i = 0; i < 7; i++)
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        const [
                                          'Mon',
                                          'Tue',
                                          'Wed',
                                          'Thu',
                                          'Fri',
                                          'Sat',
                                          'Sun',
                                        ][i],
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              i >= 5
                                                  ? AppColor.c2C57AA
                                                  : AppColor.c454F5B,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          /// Dynamic Week Rows Grid
                          for (final week in weeks)
                            _buildWeekRow(context, week),
                        ],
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

                          final String? icon =
                              (booking.icon != null && booking.icon!.isNotEmpty)
                                  ? booking.icon
                                  : null;

                          return CustomBookingCardTileWidget(
                            title: booking.bookingName ?? '',
                            time: timeDisplay,
                            confirmation: '',
                            iconPath: icon ?? "",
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
