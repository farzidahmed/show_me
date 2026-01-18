import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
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
  DateTime? selectedDay;
  DateTime? _selectedDay;
  DateTime? _rangeStartDay;
  DateTime? _rangeEndDay;

  final Map<DateTime, List<String>> events = {
    DateTime(2024, 7, 15): ["Santorini Trip"],
    DateTime(2024, 7, 16): ["Santorini Trip"],
    DateTime(2024, 7, 17): ["Santorini Trip"],
    DateTime(2024, 7, 18): ["Santorini Trip"],
    DateTime(2024, 7, 19): ["Santorini Trip"],
    DateTime(2024, 7, 20): ["Santorini Trip"],
  };

  List<String> _eventsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return events[key] ?? [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        this.focusedDay = focusedDay;
      });
    }
  }

  void _onRangeSelecte(DateTime? start, DateTime? end, DateTime focous) {
    setState(() {
      _selectedDay = null;
      focusedDay = focous;
      _rangeStartDay = start;
      _rangeEndDay = end;
    });
  }

  bool _isWithinRange(DateTime day) {
    if (_rangeStartDay == null || _rangeEndDay == null) return false;
    return day.isAfter(_rangeStartDay!.subtract(const Duration(days: 1))) &&
        day.isBefore(_rangeEndDay!.add(const Duration(days: 1)));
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
          stream: getBookingRx.getBookingStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(color: AppColor.c2C57AA),
              );
            } else if (snapShot.hasData) {
              BookingResponse response = snapShot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// -------- CALENDAR UI ----------
                  Container(
                    height: 400.h,
                    padding: EdgeInsets.all(24.sp),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: TableCalendar(
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: focusedDay,
                      selectedDayPredicate:
                          (day) => isSameDay(day, _selectedDay),
                      eventLoader: _eventsForDay,
                      startingDayOfWeek: StartingDayOfWeek.monday,
                      calendarFormat: CalendarFormat.month,
                      rangeStartDay: _rangeStartDay,
                      rangeEndDay: _rangeEndDay,
                      onRangeSelected: _onRangeSelecte,
                      rangeSelectionMode: RangeSelectionMode.toggledOn,
                      onDaySelected: _onDaySelected,
                      headerStyle: HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                        titleTextStyle: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColor.c1A1A1A,
                        ),
                        leftChevronVisible: true,
                        rightChevronVisible: true,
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
                        todayDecoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        selectedDecoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.rectangle,
                        ),
                        selectedTextStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      calendarBuilders: CalendarBuilders(
                        markerBuilder: (context, date, events) {
                          if (!_isWithinRange(date)) return null;

                          final isStart = isSameDay(date, _rangeStartDay);
                          final isEnd = isSameDay(date, _rangeEndDay);

                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              //  margin: const EdgeInsets.symmetric(horizontal: 2),
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(isStart ? 8 : 0),
                                  bottomLeft: Radius.circular(isStart ? 8 : 0),
                                  topRight: Radius.circular(isEnd ? 8 : 0),
                                  bottomRight: Radius.circular(isEnd ? 8 : 0),
                                ),
                              ),
                              child: const Text(
                                'Santorini Trip',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 6,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  /// -------- TRIP LIST ----------
                  UIHelper.verticalSpace(24.h),
                  Text(
                    "Tuesday, June 20",
                    style: TextFontStyle.headline16w600C9A9A9AsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return CustomBookingCardTileWidget(
                        title: "Flight to Athens",
                        time: "6:30 AM - 2:15 PM",
                        confirmation: "Confirmation: ABC123",
                        iconPath: Assets.icons.planIcon,
                        onTap: () {
                          NavigationService.navigateTo(
                            Routes.bookingCardDetailsScreen,
                          );
                        },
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
      ),
    );
  }
}
