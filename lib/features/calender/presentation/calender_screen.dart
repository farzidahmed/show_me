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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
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

            final selectedBookings =
                _selectedDay == null ? [] : _getBookingsForDay(_selectedDay!);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// -------- CALENDAR ----------
                Container(
                  // height: 390.h,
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

                    /// 🔴 DOT will show automatically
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

                    calendarStyle: CalendarStyle(
                      todayDecoration: const BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      todayTextStyle: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      selectedDecoration: const BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.rectangle,
                      ),
                      selectedTextStyle: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                /// -------- BOOKINGS LIST ----------
                UIHelper.verticalSpace(24.h),

                if (_selectedDay != null && selectedBookings.isNotEmpty) ...[
                  Text(
                    selectedBookings.first.dateFormatted ?? '',
                    style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: selectedBookings.length,
                    itemBuilder: (context, index) {
                      final booking = selectedBookings[index];

                      return CustomBookingCardTileWidget(
                        title: booking.bookingName ?? '',
                        time:
                            '${booking.startTimeFormatted} - ${booking.endTimeFormatted}',
                        confirmation:
                            'Confirmation: ${booking.confirmationNumber}',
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
