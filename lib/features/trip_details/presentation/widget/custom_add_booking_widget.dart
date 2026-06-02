import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class CustomAddBookingWidget extends StatefulWidget {
  final int id;
  const CustomAddBookingWidget({super.key, required this.id});

  @override
  State<CustomAddBookingWidget> createState() => _CustomAddBookingWidgetState();
}

class _CustomAddBookingWidgetState extends State<CustomAddBookingWidget> {
  // ✅ GlobalKey যোগ করা হয়েছে Form validation এর জন্য
  final _formKey = GlobalKey<FormState>();

  final _bookingName = TextEditingController();
  final _dateController = TextEditingController();
  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _confirmationController = TextEditingController();
  final _destinationController = TextEditingController();
  final _notesController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _bookingName.dispose();
    _dateController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    _confirmationController.dispose();
    _notesController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SizedBox(
        width: double.infinity,
        // ✅ Form widget দিয়ে wrap করা হয়েছে
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Add Booking",
                      style: TextFontStyle.headline20w600c2C3E50fPro,
                    ),
                    GestureDetector(
                      onTap: () {
                        NavigationService.goBack;
                      },
                      child: Icon(Icons.close),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(28.h),

                Text(
                  "Booking Title *",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                // ✅ Booking Title validation
                CustomFormField(
                  hintText: "Flight to Paris",
                  controller: _bookingName,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Booking title is required";
                    }
                    return null;
                  },
                ),
                UIHelper.verticalSpace(20.h),

                Text(
                  "Date *",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                // ✅ Date validation
                GestureDetector(
                  onTap: () {
                    DateTime minDate = DateTime(2020);
                    DateTime maxDate = DateTime(2030);
                    DateTime initialDate = DateTime.now();

                    try {
                      final tripData = getTripDetailsRx.dataFetcher.value.data;
                      if (tripData != null) {
                        if (tripData.startDate != null) {
                          minDate = tripData.startDate!;
                        }
                        if (tripData.endDate != null) {
                          maxDate = tripData.endDate!;
                        }

                        // Ensure initialDate is within bounds
                        if (initialDate.isBefore(minDate)) {
                          initialDate = minDate;
                        }
                        if (initialDate.isAfter(maxDate)) {
                          initialDate = maxDate;
                        }
                      }
                    } catch (e) {
                      log("Error fetching trip dates: $e");
                    }

                    if (_dateController.text.isNotEmpty) {
                      try {
                        DateTime parsed = DateTime.parse(_dateController.text);
                        if (!parsed.isBefore(minDate) &&
                            !parsed.isAfter(maxDate)) {
                          initialDate = parsed;
                        }
                      } catch (e) {}
                    }

                    showAppleStyleDatePicker(
                      context: context,
                      initialDate: initialDate,
                      minimumDate: minDate,
                      maximumDate: maxDate,
                      onDatePicked: (date) {
                        final formatted = DateFormat("yyyy-MM-dd").format(date);
                        setState(() {
                          _dateController.text = formatted;
                        });
                        log("Picked Date: $formatted");
                      },
                    );
                  },
                  child: AbsorbPointer(
                    child: CustomFormField(
                      hintTextStyle: TextFontStyle
                          .headline16w300cA0A4B8sfPro
                          .copyWith(fontSize: 12.sp),
                      style: TextFontStyle.headline14w400c52595FsfPro
                          .copyWith(
                            fontSize: 12.sp,
                            overflow: TextOverflow.ellipsis,
                          ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 14.h,
                      ),
                      isRead: true,
                      textInputAction: TextInputAction.next,
                      controller: _dateController,
                      hintText: "Select Date",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Date is required";
                        }
                        return null;
                      },
                      prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
                    ),
                  ),
                ),
                UIHelper.verticalSpace(20.h),

                Text(
                  "Destination",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  textInputAction: TextInputAction.next,
                  hintText: "Paris",
                  controller: _destinationController,
                ),
                UIHelper.verticalSpace(20.h),

                Row(
                  spacing: 16.w,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Start Time *",
                            style: TextFontStyle.headline16w400c52595FsfPro
                                .copyWith(color: AppColor.c1A1A1A),
                          ),
                          UIHelper.verticalSpace(8.h),

                          // ✅ Start Time validation
                          GestureDetector(
                            onTap: () {
                              showAppleStyleTimePicker(
                                context: context,
                                initialTime: selectedTime,
                                onTimePicked: (time) {
                                  setState(() {
                                    selectedTime = time;
                                    _startTimeController
                                        .text = formatTimeOfDay24Hour(time);
                                  });
                                  log('Selected: ${time.format(context)}');
                                },
                              );
                            },
                            child: AbsorbPointer(
                              child: CustomFormField(
                                hintTextStyle: TextFontStyle
                                    .headline14w400c52595FsfPro
                                    .copyWith(
                                      color: AppColor.cA0A4B8,
                                      fontSize: 13,
                                    ),
                                textInputAction: TextInputAction.next,
                                isRead: true,
                                controller: _startTimeController,
                                hintText: "Select Time",
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Start time is required";
                                  }
                                  return null;
                                },
                                prefixIcon: SvgPicture.asset(
                                  Assets.icons.tablerClock,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "End Time",
                            style: TextFontStyle.headline16w400c52595FsfPro
                                .copyWith(color: AppColor.c1A1A1A),
                          ),
                          UIHelper.verticalSpace(8.h),
                          GestureDetector(
                            onTap: () {
                              showAppleStyleTimePicker(
                                context: context,
                                initialTime: selectedTime,
                                onTimePicked: (time) {
                                  setState(() {
                                    selectedTime = time;
                                    _endTimeController
                                        .text = formatTimeOfDay24Hour(time);
                                  });
                                  log('Selected: ${time.format(context)}');
                                },
                              );
                            },
                            child: AbsorbPointer(
                              child: CustomFormField(
                                hintTextStyle: TextFontStyle
                                    .headline14w400c52595FsfPro
                                    .copyWith(
                                      color: AppColor.cA0A4B8,
                                      fontSize: 13,
                                    ),
                                isRead: true,
                                textInputAction: TextInputAction.next,
                                controller: _endTimeController,
                                hintText: "Select Time",
                                prefixIcon: SvgPicture.asset(
                                  Assets.icons.tablerClock,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(20.h),

                Text(
                  "Confirmation Number ",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  textInputAction: TextInputAction.next,
                  controller: _confirmationController,
                  hintText: "ABC123",
                ),
                UIHelper.verticalSpace(20.h),

                Text(
                  "Travel Notes",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomFormField(
                  textInputAction: TextInputAction.next,
                  maxline: 3,
                  controller: _notesController,
                  hintText: "Add Notes",
                ),
                UIHelper.verticalSpace(20.h),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Expanded(
                //       child: GestureDetector(
                //         onTap: () {
                //           NavigationService.goBack;
                //         },
                //         child: Text(
                //           "Cancel",
                //           style: TextFontStyle.headline16w500C9A9A9AsfPro
                //               .copyWith(color: AppColor.c2C3E50, fontSize: 14),
                //         ),
                //       ),
                //     ),
                //     Expanded(
                //       child: GestureDetector(
                //         onTap: () {
                //           log("end time ${_endTimeController.text}");

                //           if (_formKey.currentState!.validate()) {
                //             log(
                //               "end time>>>>>>>>>>>>: ${_endTimeController.text}",
                //             );
                //             addBookingRx
                //                 .addBooking(
                //                   bookingName: _bookingName.text,
                //                   date: _dateController.text,
                //                   destination: _destinationController.text,
                //                   startTime: _startTimeController.text,
                //                   endTime: _endTimeController.text,
                //                   confirmationNumber:
                //                       _confirmationController.text,
                //                   travelNotes: _notesController.text,
                //                   id: widget.id,
                //                 )
                //                 .waitingForSucess()
                //                 .then((success) {
                //                   if (success) {
                //                     getBookingRx.getBooking(id: widget.id);
                //                     ToastUtil.showLongToast(
                //                       'Booking Added Successfully',
                //                     );
                //                     NavigationService.goBack;
                //                   }
                //                 });
                //           }
                //         },
                //         child: Container(
                //           padding: EdgeInsets.symmetric(
                //             vertical: 18.h,
                //             horizontal: 20.w,
                //           ),
                //           decoration: BoxDecoration(
                //             color: AppColor.c2C3E50,
                //             borderRadius: BorderRadius.circular(14.r),
                //           ),
                //           child: Center(
                //             child: Text(
                //               textAlign: TextAlign.center,
                //               "Create Booking",
                //               style: TextFontStyle.headline16w500C9A9A9AsfPro
                //                   .copyWith(
                //                     color: AppColor.cFFFFFF,
                //                     fontSize: 14,
                //                   ),
                //             ),
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                CustomAddButtonWIdget(
                  fontSize: 13,
                  buttonName: "Create Booking",
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      log("end time>>>>>>>>>>>>: ${_endTimeController.text}");
                      addBookingRx
                          .addBooking(
                            bookingName: _bookingName.text,
                            date: _dateController.text,
                            destination: _destinationController.text,
                            startTime: _startTimeController.text,
                            endTime: _endTimeController.text,
                            confirmationNumber:
                                _confirmationController.text.isEmpty
                                    ? null
                                    : _confirmationController.text,
                            travelNotes: _notesController.text,
                            id: widget.id,
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              getBookingRx.getBooking(id: widget.id);
                              ToastUtil.showLongToast(
                                'Booking Added Successfully',
                              );
                              NavigationService.goBack;
                            }
                          });
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
