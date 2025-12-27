import 'dart:io';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_added_to_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_edit_to_do_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_edit_to_list_widget.dart';
import 'package:claradonaldson_app/features/booking_card_details/presentation/widget/custom_edit_booking_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/widget/custom_add_expense.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/widget/custom_edit_expense.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_add_booking_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_edit_trip.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_add_documents_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_edit_documents_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../constants/app_constants.dart';
import 'di.dart';

String formatTimeOfDay(TimeOfDay time) {
  final hour =
      time.hourOfPeriod == 0
          ? 12
          : time.hourOfPeriod; // Convert 0 to 12 for AM/PM format
  final period = time.period == DayPeriod.am ? "AM" : "PM";
  final minute = time.minute.toString().padLeft(
    2,
    '0',
  ); // Add leading zero to minutes if needed
  return "$hour:$minute $period";
}

Future<String?> pickDate({
  required BuildContext context,
  required DateTime startDate,
  required DateTime endDate,
  String dateFormat = "yyyy-MM-dd",
}) async {
  final DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: startDate,
    firstDate: startDate,
    lastDate: endDate,
  );

  if (pickedDate != null) {
    return DateFormat(dateFormat).format(pickedDate);
  }
  return null;
}

Future<void> showCustomDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  required Function(DateTime) onDatePicked,
}) async {
  final DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
  );

  if (pickedDate != null) {
    onDatePicked(pickedDate);
  }
}

String formatDate(DateTime date) {
  return DateFormat('MM/dd/yyyy').format(date);
}

String formatDateYear(DateTime date) {
  return DateFormat('yyyy-MM-dd').format(date);
}

String dashFormatDate(DateTime date) {
  return DateFormat('MM-dd-yyyy').format(date);
}

DateTime formatStringIntoDate(String date) {
  return DateFormat("MM/dd/yyyy").parse(date);
}

Future<void> showCustomTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  required Function(TimeOfDay) onTimePicked,
}) async {
  final TimeOfDay? pickedTime = await showTimePicker(
    context: context,
    initialTime: initialTime,
  );

  if (pickedTime != null) {
    onTimePicked(pickedTime);
  }
}

String formatTime(TimeOfDay time, BuildContext context) {
  final now = DateTime.now();
  final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
  return TimeOfDay.fromDateTime(dt).format(context);
}

String formatedTime(TimeOfDay time) {
  final hour =
      time.hourOfPeriod == 0
          ? 12
          : time.hourOfPeriod; // Adjusts for 12-hour format
  final minute = time.minute.toString().padLeft(
    2,
    '0',
  ); // Pads minutes with a leading zero if needed
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';

  return '$hour:$minute $period';
}

String formatTimeOfDay24Hour(TimeOfDay time) {
  final int hour = time.hour;
  final int minute = time.minute;
  return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}

TimeOfDay convertToTimeOfDay(String timeString) {
  DateFormat dateFormat = DateFormat("hh:mm a");
  DateTime dateTime = dateFormat.parse(timeString);
  return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
}

TimeOfDay formatStringToTime(String timeString) {
  try {
    final parts = timeString.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  } catch (e) {
    throw FormatException("Invalid time format: $timeString");
  }
}

// Future<void> initInternetChecker() async {
//   InternetConnectionChecker.createInstance(
//     checkInterval: const Duration(seconds: 2),
//   ).onStatusChange.listen((status) {
//     switch (status) {
//       case InternetConnectionStatus.connected:
//         // ToastUtil.showShortToast('Data connection is available.');
//         break;
//       case InternetConnectionStatus.disconnected:
//         ToastUtil.showNoInternetToast();
//         break;
//       case InternetConnectionStatus.slow:
//         ToastUtil.showShortToast('Your internet connection is slow.');
//         break;
//     }
//   });
// }

TimeOfDay parseTime(String timeString) {
  // Example parsing format: "9:00 AM"
  // Adjust this based on your app's time format (e.g., "hh:mm a")
  final timeParts = timeString.split(':');
  if (timeParts.length == 2) {
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1].split(' ')[0]);
    final isPM = timeString.contains('PM');

    // Adjust hour for AM/PM
    final adjustedHour = isPM && hour != 12 ? hour + 12 : hour;
    return TimeOfDay(hour: adjustedHour, minute: minute);
  }
  return TimeOfDay.now(); // Default to current time if parsing fails
}

Future<void> setInitValue() async {
  await appData.writeIfNull(kKeyIsLoggedIn, false);
  await appData.writeIfNull(kKeyIsFirstTime, true);

  //lisbon
  // appData.writeIfNull(kKeySelectedLat, 38.74631383626653);
  // appData.writeIfNull(kKeySelectedLng, -9.130169921874991);
  //codemen
  // await appData.writeIfNull(kKeySelectedLat, 22.818285677915657);
  // await appData.writeIfNull(kKeySelectedLng, 89.5535583794117);

  var deviceInfo = DeviceInfoPlugin();
  if (Platform.isIOS) {
    var iosDeviceInfo = await deviceInfo.iosInfo;
    appData.writeIfNull(kKeyDeviceID, iosDeviceInfo.identifierForVendor);
  } else if (Platform.isAndroid) {
    var androidDeviceInfo = await deviceInfo.androidInfo;
    appData.writeIfNull(kKeyDeviceID, androidDeviceInfo.id);
  }
  await Future.delayed(const Duration(seconds: 2));
}

void rotation() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

void showAddtripDialog({required BuildContext context}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: CustomAddTripWidget(),
        ),
  );
}

void showAddbookingDialog({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: CustomAddBookingWidget(id: id),
        ),
  );
}

void showEditTripDialog({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: CustomEditTripWidget(id: id),
        ),
  );
}

void showEditBookingDialog({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: CustomEditBookingCardWidget(id: id),
        ),
  );
}

void showCustomDialog({
  required BuildContext context,
  required String titile,
  required String subTitile,
  required String confirmButtonName,
  required String cancleButtonName,
  required String img,
  VoidCallback? noTap,
  required VoidCallback yesTap,
}) {
  showDialog(
    context: context,

    builder:
        (context) => Dialog(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Container(
            width: double.infinity,

            // margin: EdgeInsets.symmetric(horizontal: 16.w),
            padding: EdgeInsets.all(16.sp),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              border: Border.all(color: Colors.white.withAlpha(41), width: 1.5),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(Assets.icons.warningIcons, width: 78.w),
                UIHelper.verticalSpace(12.h),
                Text(titile, style: TextFontStyle.headline20w600c1A1A1AsfPro),
                UIHelper.verticalSpace(8.h),
                Text(
                  subTitile,
                  style: TextFontStyle.headline12w400c6C757DsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                UIHelper.verticalSpace(24.h),
                CustomButton(
                  onTap: yesTap,
                  btnName: confirmButtonName,
                  borderRadius: 100.r,
                ),
                UIHelper.verticalSpace(12.h),
                InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: noTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(color: AppColor.c667798),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Center(
                      child: Text(
                        cancleButtonName,
                        style: TextFontStyle.headline16w400c52595FsfPro
                            .copyWith(color: AppColor.c2C3E50),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
  );
}

void showAddToListDialog({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => AlertDialog(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 24.h,
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          content: CustomAddedToWidget(id: id),
        ),
  );
}

void showEditTodoDialog({required BuildContext context, required int id}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 24.h,
            ),
            insetPadding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 24.h,
            ),
            backgroundColor: AppColor.cF9FAFB,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            content: CustomEditTodoWidget(id: id),
          );
        },
      );
    },
  );
}

void showEditTodoList({required BuildContext context}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomEditToListWidget(),
        ),
  );
}

void showAddExpense({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomAddExpense(id: id),
        ),
  );
}

void showEditExpense({
  required BuildContext context,
  required int tripId,
  required int expenseId,
}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomEditExpense(tripId: tripId, expenseId: expenseId),
        ),
  );
}

void showAddDocuments({required BuildContext context}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomAddDocumentsWidget(),
        ),
  );
}

void showEditDocumentes({required BuildContext context, required int id}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomEditDocumentesWidget(id: id),
        ),
  );
}

void shwoSeletedDialog({required BuildContext context}) {
  showDialog(
    context: context,

    barrierDismissible: true,

    builder:
        (context) => Dialog(
          alignment: Alignment.centerRight,
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          //  insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.sp),
            child: Text(
              "Expense simplification is available only when all expenses are in the same currency.• If multiple currencies are used, simplification will apply separately within each currency group.• For example, if there are two expenses in euros and two in dollars, the euro expenses will be simplified together, and the dollar expenses will be simplified together.• Once all expenses are converted into a single currency, all expenses can be simplified together.",
              style: TextFontStyle.headline12w300cA0A4B8sfPro.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColor.c6C757D,
              ),
            ),
          ),
        ),
  );
}

void showMember({required BuildContext context}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      List<String> members = ["dominic"]; // dynamic list

      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            alignment: Alignment.centerRight,
            insetPadding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 24.h,
            ),
            backgroundColor: AppColor.cF9FAFB,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(20.sp),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // CLOSE ICON
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.close),
                    ),
                  ),

                  UIHelper.verticalSpace(12.h),
                  CustomFormField(hintText: "Adding member"),
                  UIHelper.verticalSpace(20.h),
                  // ✅ DYNAMIC MEMBER LIST
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: Container(
                          padding: EdgeInsets.all(17.sp),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColor.cFFFFFF,
                            border: Border.all(color: AppColor.cE2E5F0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                members[index],
                                style: TextFontStyle.headline16w400c52595FsfPro
                                    .copyWith(color: AppColor.c6C757D),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    members.removeAt(index);
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.all(4.sp),
                                  decoration: BoxDecoration(
                                    color: AppColor.cDFE3E8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.close),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  UIHelper.verticalSpace(12.h),

                  // ✅ ADD BUTTON
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        members.add("New Member ${members.length + 1}");
                      });
                    },
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(12.sp),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          color: AppColor.cFFFFFF,
                          border: Border.all(color: AppColor.cE2E5F0),
                        ),
                        child: Icon(Icons.add, color: AppColor.c2C3E50),
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  // SAVE BUTTON
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: 174.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(
                        horizontal: 32.w,
                        vertical: 18.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.c2C3E50,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        "Save Members",
                        style: TextFontStyle.headline16w500C9A9A9AsfPro
                            .copyWith(color: AppColor.cFFFFFF),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

void showMemberDialog({
  required BuildContext context,
  required String titile,
  required String subTitile,
  required String confirmButtonName,
  required String cancleButtonName,
  required String img,
  VoidCallback? noTap,
  required VoidCallback yesTap,
}) {
  showDialog(
    context: context,

    builder:
        (context) => Dialog(
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Container(
            width: double.infinity,

            // margin: EdgeInsets.symmetric(horizontal: 16.w),
            padding: EdgeInsets.all(24.sp),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              border: Border.all(color: Colors.white.withAlpha(41), width: 1.5),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // SvgPicture.asset(Assets.icons.warningIcons, width: 78.w),
                // UIHelper.verticalSpace(12.h),
                Text(
                  titile,
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c000000,
                  ),
                ),
                // UIHelper.verticalSpace(8.h),
                // Text(
                //   subTitile,
                //   style: TextFontStyle.headline12w400c6C757DsfPro.copyWith(
                //     color: AppColor.c6C757D,
                //   ),
                // ),
                UIHelper.verticalSpace(20.h),

                // InkWell(
                //   splashColor: Colors.transparent,
                //   highlightColor: Colors.transparent,
                //   onTap: noTap,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(vertical: 14.h),
                //     decoration: BoxDecoration(
                //       color: Colors.transparent,
                //       border: Border.all(color: AppColor.c667798),
                //       borderRadius: BorderRadius.circular(100.r),
                //     ),
                //     child: Center(
                //       child:
                //     ),
                //   ),
                // ),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: noTap,
                        child: Text(
                          cancleButtonName,
                          style: TextFontStyle.headline16w200cA0A4B8sfPro
                              .copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColor.c2C3E50,
                              ),
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),
                    Expanded(
                      child: GestureDetector(
                        onTap: yesTap,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 18.h,
                            horizontal: 42.w,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.cEF4444,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x28000000),
                                blurRadius: 4,
                                offset: Offset(0, 4),
                                spreadRadius: 0,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(14.h),
                          ),
                          child: Center(
                            child: Text(
                              "Delete",
                              style: TextFontStyle.headline16w500cFFFFFFsfPro,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
  );
}

Future<void> showAppleStyleDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime minimumDate,
  required DateTime maximumDate,
  required Function(DateTime) onDatePicked,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: AppleStyleCalendar(
          initialDate: initialDate,
          minDate: minimumDate,
          maxDate: maximumDate,
          onDatePicked: (date) {
            onDatePicked(date);
            Navigator.pop(context);
          },
        ),
      );
    },
  );
}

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

// custom ios time picker

Future<void> showAppleStyleTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  required Function(TimeOfDay) onTimePicked,
}) async {
  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: AppleStyleTimePicker(
          initialTime: initialTime,
          onTimePicked: (time) {
            onTimePicked(time);
            Navigator.pop(context); // ✅ শুধু button press এ close হবে
          },
        ),
      );
    },
  );
}

// 2️⃣ Apple Style Time Picker Widget
class AppleStyleTimePicker extends StatefulWidget {
  final TimeOfDay initialTime;
  final Function(TimeOfDay) onTimePicked;

  const AppleStyleTimePicker({
    super.key,
    required this.initialTime,
    required this.onTimePicked,
  });

  @override
  State<AppleStyleTimePicker> createState() => _AppleStyleTimePickerState();
}

class _AppleStyleTimePickerState extends State<AppleStyleTimePicker> {
  late int _selectedHour;
  late int _selectedMinute;
  late int _selectedPeriod; // 0 = AM, 1 = PM

  @override
  void initState() {
    super.initState();
    _selectedHour =
        widget.initialTime.hourOfPeriod == 0
            ? 12
            : widget.initialTime.hourOfPeriod;
    _selectedMinute = widget.initialTime.minute;
    _selectedPeriod = widget.initialTime.period == DayPeriod.am ? 0 : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Time',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
              Text(
                _formatTime(),
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Time Picker
          SizedBox(
            height: 200.h,
            child: Row(
              children: [
                // Hour Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedHour - 1,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedHour = index + 1;
                      });
                    },
                    children: List.generate(
                      12,
                      (index) => Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      ),
                    ),
                  ),
                ),

                // Minute Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedMinute,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedMinute = index;
                      });
                      // ✅ শুধু state update
                    },
                    children: List.generate(
                      60,
                      (index) => Center(
                        child: Text(
                          index.toString().padLeft(2, '0'),
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      ),
                    ),
                  ),
                ),

                // AM/PM Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedPeriod,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedPeriod = index;
                      });
                    },
                    children: [
                      Center(
                        child: Text('AM', style: TextStyle(fontSize: 20.sp)),
                      ),
                      Center(
                        child: Text('PM', style: TextStyle(fontSize: 20.sp)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                int hour24 = _selectedHour == 12 ? 0 : _selectedHour;
                if (_selectedPeriod == 1) {
                  hour24 += 12;
                }
                widget.onTimePicked(
                  TimeOfDay(hour: hour24, minute: _selectedMinute),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                'Done',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime() {
    return '$_selectedHour:${_selectedMinute.toString().padLeft(2, '0')} ${_selectedPeriod == 0 ? 'AM' : 'PM'}';
  }
}
