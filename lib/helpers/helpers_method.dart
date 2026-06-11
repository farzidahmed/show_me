import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/apple_style_calendar.dart';
import 'package:claradonaldson_app/common/apple_style_time_picker.dart';
import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_added_to_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_edit_to_do_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_edit_to_list_widget.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_attachments_documentation.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_edit_booking_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/widget/custom_add_expense.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/widget/custom_edit_expense.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_add_booking_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_edit_trip.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_add_documents_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_add_folder_member_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_edit_folder_member_widget.dart';
import 'package:claradonaldson_app/features/wallet_list/presentation/widget/custom_edit_documents_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/common/custom_modal_shell_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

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
          // contentPadding: EdgeInsets.symmetric(
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          //   horizontal: 16.w,
          //   vertical: 24.h,
          // ),
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          //  insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                SvgPicture.asset(Assets.icons.warningIcons, width: 80.w),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(titile, style: TextFontStyle.headline20w600c1A1A1AsfPro),
                UIHelper.verticalSpaceSmall,
                Text(
                  subTitile,
                  style: TextFontStyle.headline12w400c6C757DsfPro.copyWith(
                    color: AppColor.c6C757D,
                  ),
                ),
                UIHelper.verticalSpaceMediumLarge,
                CustomButton(
                  onTap: yesTap,
                  btnName: confirmButtonName,
                  borderRadius: 100.r,
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: noTap,
                  child: Container(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    padding: EdgeInsets.symmetric(vertical: 16.h),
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
        (context) => CustomModalShellWidget(
          title: "Add To-Do",
          child: CustomAddedToWidget(id: id),
        ),
  );
}

void showEditTodoDialog({
  required BuildContext context,
  required int id,
  required int todosId,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return CustomModalShellWidget(
            title: "Edit To-Do",
            child: CustomEditTodoWidget(id: id, todosId: todosId),
          );
        },
      );
    },
  );
}

void showEditTodoList({required BuildContext context, required int tripId}) {
  log("trip Id $tripId");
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
          child: CustomEditToListWidget(tripId: tripId),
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

void showAddDocuments({required BuildContext context, required int id}) {
  log("Memberid>>>>>>>>>>>>>$id");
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
          child: CustomAddDocumentsWidget(id: id),
        ),
  );
}

void showEditDocumentes({
  required BuildContext context,
  required int id,
  VoidCallback? onSuccess,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          backgroundColor: AppColor.cF9FAFB,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: CustomEditDocumentesWidget(id: id, onSuccess: onSuccess),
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.all(16.sp),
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
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              padding: EdgeInsets.all(16.sp),
              child: CustomAddFolderMemeberWidget(members: members),
            ),
          );
        },
      );
    },
  );
}

void showEditMemberDialog({
  required BuildContext context,
  required String initialName,
  required int memberId,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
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
          padding: EdgeInsets.all(16.sp),
          child: CustomEditFolderMemberWidget(
            initialName: initialName,
            memberId: memberId,
          ),
        ),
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                // SvgPicture.asset(Assets.icons.warningIcons, width: 80.w),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                // UIHelper.verticalSpaceMedium,
                Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    titile,
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c000000,
                    ),
                  ),
                ),
                // UIHelper.verticalSpaceSmall,
                // Text(
                //   subTitile,
                //   style: TextFontStyle.headline12w400c6C757DsfPro.copyWith(
                //     color: AppColor.c6C757D,
                //   ),
                // ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,

                // InkWell(
                //   splashColor: Colors.transparent,
                //   highlightColor: Colors.transparent,
                //   onTap: noTap,
                //   child: Container(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                //     padding: EdgeInsets.symmetric(vertical: 16.h),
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
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    Expanded(
                      child: GestureDetector(
                        onTap: yesTap,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            vertical: 16.h,
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            horizontal: 40.w,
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

// apple date picker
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

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return Center(
        child:
            Platform.isAndroid
                ? CircularProgressIndicator(color: AppColor.c294957)
                : CupertinoActivityIndicator(color: AppColor.c294957),
      );
    },
  );
}

void showAttachnmentDocuments({
  required BuildContext context,
  required int id,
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
          child: CustomAttachmentsDocumentation(id: id),
        ),
  );
}

void showInfoDialog(BuildContext context) {
  showDialog(
    context: context,
    builder:
        (_) => Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        "Expense simplification is available only when all expenses are in the same currency.\n\n"
                        "• If multiple currencies are used, simplification will apply separately within each currency group.\n"
                        "• For example, if there are two expenses in euros and two in dollars, the euro expenses will be simplified together, and the dollar expenses will be simplified together.\n"
                        "• Once all expenses are converted into a single currency, all expenses can be simplified together.",
                        style: TextFontStyle.headline14w400c3D4040sfPro
                            .copyWith(color: AppColor.c6C757D, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
  );
}
