import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class AppleStyleCalendar extends StatefulWidget {
  final DateTime initialDate;
  final DateTime minDate;
  final DateTime maxDate;
  final Function(DateTime) onDatePicked;

  const AppleStyleCalendar({
    super.key,
    required this.initialDate,
    required this.minDate,
    required this.maxDate,
    required this.onDatePicked,
  });

  @override
  State<AppleStyleCalendar> createState() => _AppleStyleCalendarState();
}

class _AppleStyleCalendarState extends State<AppleStyleCalendar> {
  late DateTime _focusedDay;
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = widget.initialDate;
    _selectedDay = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Header (July, 2024 ⌄)
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: Text(
          //     DateFormat.yMMMM().format(_focusedDay),
          //     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          //   ),
          // ),

          // const SizedBox(height: 12),
          TableCalendar(
            firstDay: widget.minDate,
            lastDay: widget.maxDate,
            focusedDay: _focusedDay,
            weekNumbersVisible: false,
            headerVisible: true,
            headerStyle: const HeaderStyle(
              formatButtonVisible: false, // 👈 "2 weeks" remove
              titleCentered: true,
            ),
            startingDayOfWeek: StartingDayOfWeek.monday,

            // daysOfWeekStyle: const DaysOfWeekStyle(
            //   weekdayStyle: TextStyle(color: Colors.grey),
            //   weekendStyle: TextStyle(color: Colors.grey),
            // ),
            calendarStyle: CalendarStyle(
              tableBorder: TableBorder.all(color: Colors.transparent),
              cellMargin: EdgeInsets.zero,
              cellPadding: EdgeInsets.zero,

              selectedDecoration: BoxDecoration(
                color: Color(0xFF2E3A46),
                shape: BoxShape.circle,
              ),
              selectedTextStyle: TextStyle(color: Colors.white),

              todayDecoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
              ),
              todayTextStyle: TextStyle(
                color:
                    Colors
                        .black, 
              ),
            ),

            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });

              widget.onDatePicked(selectedDay);
            },
          ),
        ],
      ),
    );
  }
}
