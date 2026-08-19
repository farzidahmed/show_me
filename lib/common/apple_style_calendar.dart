import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
    final firstDate =
        widget.minDate.isBefore(DateTime(2001, 1, 1))
            ? widget.minDate
            : DateTime(2001, 1, 1);
    final lastDate =
        widget.maxDate.isAfter(DateTime(2100, 12, 31))
            ? widget.maxDate
            : DateTime(2100, 12, 31);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Header with Month Name & Year Dropdown
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      final prevMonth = DateTime(
                        _focusedDay.year,
                        _focusedDay.month - 1,
                        1,
                      );
                      if (!prevMonth.isBefore(firstDate)) {
                        setState(() {
                          _focusedDay = prevMonth;
                        });
                      }
                    },
                    icon: const Icon(
                      Icons.chevron_left,
                      color: Color(0xFF2E3A46),
                      size: 24,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat.MMMM().format(_focusedDay),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2E3A46),
                        ),
                      ),
                      const SizedBox(width: 4),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: _focusedDay.year.clamp(
                            firstDate.year,
                            lastDate.year,
                          ),
                          isDense: true,
                          menuMaxHeight: 200,
                          icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Color(0xFF2E3A46),
                            size: 20,
                          ),
                          dropdownColor: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2E3A46),
                          ),
                          items: List.generate(
                            lastDate.year - firstDate.year + 1,
                            (index) {
                              final year = firstDate.year + index;
                              return DropdownMenuItem<int>(
                                value: year,
                                child: Text(
                                  '$year',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2E3A46),
                                  ),
                                ),
                              );
                            },
                          ),
                          onChanged: (int? newYear) {
                            if (newYear != null) {
                              setState(() {
                                final daysInNewMonth = DateUtils.getDaysInMonth(
                                  newYear,
                                  _focusedDay.month,
                                );
                                final newDay =
                                    _focusedDay.day <= daysInNewMonth
                                        ? _focusedDay.day
                                        : daysInNewMonth;
                                _focusedDay = DateTime(
                                  newYear,
                                  _focusedDay.month,
                                  newDay,
                                );
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      final nextMonth = DateTime(
                        _focusedDay.year,
                        _focusedDay.month + 1,
                        1,
                      );
                      if (!nextMonth.isAfter(lastDate)) {
                        setState(() {
                          _focusedDay = nextMonth;
                        });
                      }
                    },
                    icon: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF2E3A46),
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            TableCalendar(
              firstDay: firstDate,
              lastDay: lastDate,
              focusedDay: _focusedDay,
              weekNumbersVisible: false,
              headerVisible: false,
              startingDayOfWeek: StartingDayOfWeek.monday,
              onPageChanged: (focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;
                });
              },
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
                todayTextStyle: TextStyle(color: Colors.black),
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
      ),
    );
  }
}
