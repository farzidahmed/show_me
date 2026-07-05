import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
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

class CustomEditBookingCardWidget extends StatefulWidget {
  final int id;
  const CustomEditBookingCardWidget({super.key, required this.id});

  @override
  State<CustomEditBookingCardWidget> createState() =>
      _CustomEditBookingCardWidgetState();
}

class _CustomEditBookingCardWidgetState
    extends State<CustomEditBookingCardWidget> {
  final _bookingNameController = TextEditingController();

  final _destinationController = TextEditingController();

  final _dateController = TextEditingController();
  final _locationController = TextEditingController();
  final _numberController = TextEditingController();

  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();

  final _descriptionController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  bool _isInitialized = false;

  @override
  void dispose() {
    _bookingNameController.dispose();
    _destinationController.dispose();
    _dateController.dispose();
    _endTimeController.dispose();
    _startTimeController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("Edit booking>>>>>>>>>>>>>>>${widget.id}");
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: StreamBuilder(
        stream: getBookingDetailsRx.getTripDetailsStream,
        builder: (context, snapShot) {
          if (snapShot.connectionState == ConnectionState.waiting) {
            return SizedBox.shrink();
          } else if (snapShot.hasData) {
            // BookingResponse response = snapShot.data;
            GetBookingDetailsResponse response = snapShot.data;
            String formatTime(String time) {
              if (time.isEmpty || time == "null") return "";

              try {
                final parsedTime = DateFormat("HH:mm:ss").parse(time);
                return DateFormat("HH:mm").format(parsedTime);
              } catch (e) {
                return time;
              }
            }

            String formatDate(String date) {
              if (date.isEmpty || date == "null") return "";
              return date.split(' ').first;
            }

            if (!_isInitialized) {
              _bookingNameController.text = response.data?.bookingName ?? "";
              _startDateController.text = formatDate(
                response.data?.startDate?.toString() ?? "",
              );
              _endDateController.text = formatDate(
                response.data?.endDate?.toString() ?? "",
              );
              _startTimeController.text = formatTime(
                response.data?.startTime?.toString() ?? "",
              );
              _endTimeController.text = formatTime(
                response.data?.endTime?.toString() ?? "",
              );
              _locationController.text = response.data?.destination ?? "";
              _numberController.text = response.data?.confirmationNumber ?? "";
              _descriptionController.text = response.data?.travelNotes ?? "";

              // We need to defer setting it to true so that it doesn't cause any race condition, but since this is just assignments, it's fine.
              _isInitialized = true;
            }
            return SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Text(
                    //       "Edit Booking Details",
                    //       style: TextFontStyle.headline20w600c2C3E50fPro,
                    //     ),
                    //     GestureDetector(
                    //       onTap: () {
                    //         NavigationService.goBack;
                    //       },
                    //       child: Icon(Icons.close),
                    //     ),
                    //   ],
                    // ),

                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    // UIHelper.verticalSpaceMedium,
                    Text(
                      "Booking Name *",
                      style: TextFontStyle.headline14w500c1A1A1AsfPro,
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      hintText: "Aegean Airlines Flight A3 402",
                      controller: _bookingNameController,
                    ),
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMediumLarge,

                    Row(
                      spacing: 16.w,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Start Date *",
                                style: TextFontStyle.headline14w500c1A1A1AsfPro
                                    .copyWith(
                                      color: AppColor.c1A1A1A,
                                      // fontSize: 14.sp,
                                      // fontWeight: FontWeight.w500,
                                    ),
                              ),
                              UIHelper.verticalSpaceSmall,
                              GestureDetector(
                                onTap: () {
                                  DateTime minDate = DateTime(2020);
                                  DateTime maxDate = DateTime(2030);
                                  DateTime initialDate = DateTime.now();

                                  try {
                                    final tripData =
                                        getTripDetailsRx.dataFetcher.value.data;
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

                                  if (_startDateController.text.isNotEmpty) {
                                    try {
                                      DateTime parsed = DateTime.parse(
                                        _startDateController.text,
                                      );
                                      if (!parsed.isBefore(minDate) &&
                                          !parsed.isAfter(maxDate)) {
                                        initialDate = parsed;
                                      }
                                    } catch (e) {}
                                  }

                                  if (_endDateController.text.isNotEmpty) {
                                    try {
                                      DateTime parsedEnd = DateTime.parse(
                                        _endDateController.text,
                                      );
                                      maxDate = parsedEnd;
                                      if (initialDate.isAfter(maxDate)) {
                                        initialDate = maxDate;
                                      }
                                    } catch (e) {}
                                  }

                                  showAppleStyleDatePicker(
                                    context: context,
                                    initialDate: initialDate,
                                    minimumDate: minDate,
                                    maximumDate: maxDate,
                                    onDatePicked: (date) {
                                      final formatted = DateFormat(
                                        "yyyy-MM-dd",
                                      ).format(date);
                                      setState(() {
                                        _startDateController.text = formatted;
                                      });
                                      log("Picked Start Date: $formatted");
                                    },
                                  );
                                },
                                child: AbsorbPointer(
                                  child: CustomFormField(
                                    // hintTextStyle: TextFontStyle
                                    //     .headline16w300cA0A4B8sfPro
                                    //     .copyWith(fontSize: 12.sp),
                                    // style: TextFontStyle
                                    //     .headline14w400c52595FsfPro
                                    //     .copyWith(
                                    //       // fontSize: 12.sp,
                                    //       // overflow: TextOverflow.ellipsis,
                                    //     ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                      vertical: 16.h,
                                    ),
                                    isRead: true,
                                    fillColor: AppColor.cFFFFFF,
                                    textInputAction: TextInputAction.next,
                                    controller: _startDateController,
                                    hintText: "Start Date",
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return "Start date is required";
                                      }
                                      return null;
                                    },
                                    prefixIcon: Padding(
                                      padding: EdgeInsets.all(4.sp),
                                      child: SvgPicture.asset(
                                        Assets.icons.dateIcon,
                                        width: 14.w,
                                        height: 14.h,
                                      ),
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
                                "End Date",
                                style: TextFontStyle.headline14w500c1A1A1AsfPro
                                    .copyWith(
                                      color: AppColor.c1A1A1A,
                                      // fontSize: 14.sp,
                                      // fontWeight: FontWeight.w500,
                                    ),
                              ),
                              UIHelper.verticalSpaceSmall,
                              GestureDetector(
                                onTap: () {
                                  DateTime minDate = DateTime(2020);
                                  DateTime maxDate = DateTime(2030);
                                  DateTime initialDate = DateTime.now();

                                  try {
                                    final tripData =
                                        getTripDetailsRx.dataFetcher.value.data;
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

                                  if (_startDateController.text.isNotEmpty) {
                                    try {
                                      minDate = DateTime.parse(
                                        _startDateController.text,
                                      );
                                      if (initialDate.isBefore(minDate)) {
                                        initialDate = minDate;
                                      }
                                    } catch (e) {}
                                  }

                                  if (_endDateController.text.isNotEmpty) {
                                    try {
                                      DateTime parsedEnd = DateTime.parse(
                                        _endDateController.text,
                                      );
                                      if (!parsedEnd.isBefore(minDate) &&
                                          !parsedEnd.isAfter(maxDate)) {
                                        initialDate = parsedEnd;
                                      }
                                    } catch (e) {}
                                  }

                                  showAppleStyleDatePicker(
                                    context: context,
                                    initialDate: initialDate,
                                    minimumDate: minDate,
                                    maximumDate: maxDate,
                                    onDatePicked: (date) {
                                      final formatted = DateFormat(
                                        "yyyy-MM-dd",
                                      ).format(date);
                                      setState(() {
                                        _endDateController.text = formatted;
                                      });
                                      log("Picked End Date: $formatted");
                                    },
                                  );
                                },
                                child: AbsorbPointer(
                                  child: CustomFormField(
                                    // hintTextStyle: TextFontStyle
                                    //     .headline16w300cA0A4B8sfPro
                                    //     .copyWith(fontSize: 12.sp),
                                    // style: TextFontStyle
                                    //     .headline14w400c52595FsfPro
                                    //     .copyWith(
                                    //       // fontSize: 12.sp,
                                    //       // overflow: TextOverflow.ellipsis,
                                    //     ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                      vertical: 16.h,
                                    ),
                                    isRead: true,
                                    fillColor: AppColor.cFFFFFF,
                                    textInputAction: TextInputAction.next,
                                    controller: _endDateController,
                                    hintText: "End Date",
                                    prefixIcon: Padding(
                                      padding: EdgeInsets.all(4.sp),
                                      child: SvgPicture.asset(
                                        Assets.icons.dateIcon,
                                        width: 14.w,
                                        height: 14.h,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    Row(
                      spacing: 16.w,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Start Time *",
                                style: TextFontStyle.headline14w500c1A1A1AsfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),

                              UIHelper.verticalSpaceSmall,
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
                                    isRead: true,
                                    textInputAction: TextInputAction.next,
                                    controller: _startTimeController,
                                    hintText: "Start Time",
                                    prefixIcon: Padding(
                                      padding: EdgeInsets.all(4.sp),
                                      child: SvgPicture.asset(
                                        Assets.icons.tablerClock,
                                      ),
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
                                style: TextFontStyle.headline14w500c1A1A1AsfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),

                              UIHelper.verticalSpaceSmall,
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
                                    isRead: true,
                                    textInputAction: TextInputAction.next,
                                    controller: _endTimeController,
                                    hintText: "End Time",
                                    prefixIcon: Padding(
                                      padding: EdgeInsets.all(4.sp),
                                      child: SvgPicture.asset(
                                        Assets.icons.tablerClock,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,

                    Text(
                      "Destination",
                      style: TextFontStyle.headline14w500c1A1A1AsfPro,
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      controller: _locationController,
                      hintText: "Athens International Airport (ATH)",
                    ),
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    Text(
                      "Confirmation Number",
                      style: TextFontStyle.headline14w500c1A1A1AsfPro,
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      controller: _numberController,
                      hintText: "ABC123",
                    ),
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    Text(
                      "Travel Notes",
                      style: TextFontStyle.headline14w500c1A1A1AsfPro,
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      // hintTextStyle: TextFontStyle.headline16w300cA0A4B8sfPro
                      //     .copyWith(
                      //       // fontSize: 16.sp,
                      //       // fontStyle: FontStyle.italic,
                      //     ),
                      controller: _descriptionController,
                      hintText: "Add Notes",
                      maxline: 3,
                    ),

                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    CustomAddButtonWIdget(
                      buttonName: "Save Changes",
                      onTap: () {
                        log("Eidt id >>>>>>>>>>>${widget.id}");
                        editBookingRx
                            .editBookingTrip(
                              bookingName: _bookingNameController.text,
                              date: _startDateController.text,
                              endDate:
                                  _endDateController.text.isEmpty
                                      ? null
                                      : _endDateController.text,
                              destination: _destinationController.text,
                              startTime: _startTimeController.text,
                              endTime: _endTimeController.text,
                              confirmationNumber: _numberController.text,
                              travelNotes: _descriptionController.text,
                              id: widget.id,
                            )
                            .waitingForSucess()
                            .then((succes) {
                              if (succes) {
                                ToastUtil.showLongToast(
                                  "Booking updated successfully",
                                );
                                getBookingDetailsRx.getBooking(id: widget.id);
                                getBookingRx.getBooking(
                                  id: getBookingDetailsRx.tripId ?? 0,
                                );

                                log(
                                  "Trip id><><><><><><><><><><><><><><><><>${getBookingDetailsRx.tripId}",
                                );
                                NavigationService.goBack;
                              }
                            });
                      },
                    ),
                  ],
                ),
              ),
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
