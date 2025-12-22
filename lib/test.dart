// // import 'dart:io';

// // import 'package:file_picker/file_picker.dart';
// // import 'package:flutter/material.dart';

// // class SingleFilepickerScreen extends StatefulWidget {
// //   const SingleFilepickerScreen({super.key});

// //   @override
// //   State<SingleFilepickerScreen> createState() => _SingleFilepickerScreenState();
// // }

// // class _SingleFilepickerScreenState extends State<SingleFilepickerScreen> {
// //   // Variable for
// //   // showing single file
// //   File? _file;

// //   getFile() async {
// //     FilePickerResult? result = await FilePicker.platform.pickFiles();

// //     if (result != null) {
// //       final file = File(result.files.single.path!);
// //       _file = file;
// //       setState(() {});
// //     } else {
// //       // User canceled the picker
// //       // You can show snackbar or fluttertoast
// //       // here like this to show warning to user
// //       // ignore: use_build_context_synchronously
// //       ScaffoldMessenger.of(
// //         context,
// //       ).showSnackBar(const SnackBar(content: Text('Please select file')));
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         children: [
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             children: [
// //               Text(
// //                 _file != null ? "File Name:- " : "No file is Selected",
// //                 textAlign: TextAlign.center,
// //                 style: const TextStyle(
// //                   color: Colors.black,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             crossAxisAlignment: CrossAxisAlignment.center,
// //             children: [
// //               Text(
// //                 _file != null ? _file!.path.split("/").last : "",
// //                 textAlign: TextAlign.center,
// //                 style: const TextStyle(color: Colors.black),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
// //       floatingActionButton: FloatingActionButton.extended(
// //         onPressed: () {
// //           getFile();
// //         },
// //         label: const Text("Select File"),
// //       ),
// //     );
// //   }
// // }

// import 'package:device_calendar/device_calendar.dart';
// import 'package:flutter/material.dart';

// class CalendarScreen extends StatefulWidget {
//   const CalendarScreen({super.key});

//   @override
//   State<CalendarScreen> createState() => _CalendarScreenState();
// }

// class _CalendarScreenState extends State<CalendarScreen> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;

//   @override
//   void initState() {
//     super.initState();
//     setCurentLocation(); // ✅ timezone initialize
//   }
// Location _currentLocation = getLocation('Etc/UTC');

// Future<void> setCurentLocation() async {
//   String timezone = 'Etc/UTC';
//   try {
//     timezone = await FlutterNativeTimezone.getLocalTimezone();
//   } catch (e) {
//     print('Could not get the local timezone');
//   }

//   _currentLocation = getLocation(timezone);
//   setLocalLocation(_currentLocation);
// }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Calendar")),
//       body: Column(
//         children: [
//           TableCalendar(
//             focusedDay: _focusedDay,
//             firstDay: DateTime(2000),
//             lastDay: DateTime(2100),
//             selectedDayPredicate: (day) {
//               return isSameDay(_selectedDay, day);
//             },
//             onDaySelected: (selectedDay, focusedDay) {
//               setState(() {
//                 _selectedDay = selectedDay;
//                 _focusedDay = focusedDay;

//                 // ✅ Convert into TZDateTime
//                 final tzDate = TZDateTime.from(
//                   selectedDay,
//                   _currentLocation,
//                 );

//                 print("Selected TZ Date: $tzDate");
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Sample events
  final Map<DateTime, List<String>> _events = {
    DateTime.utc(2025, 12, 22): ['Event 1', 'Event 2'],
    DateTime.utc(2025, 12, 23): ['Event 3'],
  };

  List<String> _getEventsForDay(DateTime day) {
    return _events[DateTime.utc(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apple Calendar Clone')),
      body: Column(
        children: [
          TableCalendar(
            weekNumbersVisible: false,
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) {
              return isSameDay(_selectedDay, day);
            },
            startingDayOfWeek: StartingDayOfWeek.monday,
            headerStyle: const HeaderStyle(
              formatButtonVisible: true,
              titleCentered: true,
              leftChevronIcon: Icon(Icons.chevron_left),
              rightChevronIcon: Icon(Icons.chevron_right),
            ),
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
            ),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: _getEventsForDay,
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, date, events) {
                if (events.isNotEmpty) {
                  return Positioned(
                    bottom: 4.h,
                    child: Container(
                      width: 20,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child:
                _selectedDay == null
                    ? const Center(child: Text('No day selected'))
                    : ListView(
                      children:
                          _getEventsForDay(
                            _selectedDay!,
                          ).map((e) => ListTile(title: Text(e))).toList(),
                    ),
          ),
        ],
      ),
    );
  }
}
