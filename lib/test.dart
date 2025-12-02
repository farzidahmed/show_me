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
