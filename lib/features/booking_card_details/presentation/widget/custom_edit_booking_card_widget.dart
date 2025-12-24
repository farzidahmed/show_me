import 'dart:developer';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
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

  final _descriptionController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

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
    return StreamBuilder(
      stream: getBookingDetailsRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        } else if (snapShot.hasData) {
          // BookingResponse response = snapShot.data;
          GetBookingDetailsResponse response = snapShot.data;

          _bookingNameController.text = response.data?.bookingName ?? "";
          _dateController.text = response.data?.date.toString() ?? "";
          _startTimeController.text = response.data?.startTime ?? "";
          _endTimeController.text = response.data?.endTime ?? "";
          _locationController.text = response.data?.destination ?? "";
          _numberController.text = response.data?.confirmationNumber ?? "";
          _descriptionController.text = response.data?.travelNotes ?? "";
          return SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Edit Booking Details",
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

                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Booking Name",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    hintText: "Aegean Airlines Flight A3 402",
                    controller: _bookingNameController,
                  ),
                  UIHelper.verticalSpace(28.h),
                  Text(
                    "Date",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _dateController,
                    hintText: "Date",
                    prefixIcon: GestureDetector(
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                          // barrierColor: Colors.transparent,
                        );
                        if (picked != null) {
                          setState(() {
                            selectedDate = picked;
                            // Format the date if needed
                            _dateController.text = formatDate(selectedDate);
                            // "${picked.year}-${picked.month}-${picked.day}";
                          });
                          log("Date $selectedDate");
                        }
                      },
                      child: SvgPicture.asset(Assets.icons.dateIcon),
                    ),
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
                              "Start Time (optional)",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpace(8.h),
                            CustomFormField(
                              controller: _startTimeController,
                              hintText: "Paris, France",
                              prefixIcon: GestureDetector(
                                onTap: () async {
                                  final TimeOfDay? picked =
                                      await showTimePicker(
                                        context: context,
                                        initialTime: selectedTime,

                                        // barrierColor: Colors.transparent,
                                      );
                                  if (picked != null) {
                                    setState(() {
                                      selectedTime = picked;
                                      // Format the date if needed
                                      _startTimeController.text = formatedTime(
                                        selectedTime,
                                      );
                                      // "${picked.year}-${picked.month}-${picked.day}";
                                    });
                                    log("Date $selectedTime");
                                  }
                                },
                                child: SvgPicture.asset(
                                  Assets.icons.tablerClock,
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
                              "End Time (optional)",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpace(8.h),
                            CustomFormField(
                              controller: _endTimeController,
                              hintText: "Paris, France",
                              prefixIcon: GestureDetector(
                                onTap: () async {
                                  final TimeOfDay? picked =
                                      await showTimePicker(
                                        context: context,
                                        initialTime: selectedTime,

                                        // barrierColor: Colors.transparent,
                                      );
                                  if (picked != null) {
                                    setState(() {
                                      selectedTime = picked;
                                      // Format the date if needed
                                      _endTimeController.text = formatedTime(
                                        selectedTime,
                                      );
                                      // "${picked.year}-${picked.month}-${picked.day}";
                                    });
                                    log("Date $selectedTime");
                                  }
                                },
                                child: SvgPicture.asset(
                                  Assets.icons.tablerClock,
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
                    "Location (optional)",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _locationController,
                    hintText: "Athens International Airport (ATH)",
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Confirmation Number (optional)",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _numberController,
                    hintText: "ABC123",
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Travel Notes (optional)",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _descriptionController,
                    hintText: "Add notes about your trip...",
                    maxline: 3,
                  ),

                  UIHelper.verticalSpace(10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 50.h),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            NavigationService.goBack;
                          },
                          child: Text(
                            "Cancel",
                            style: TextFontStyle.headline16w500C9A9A9AsfPro
                                .copyWith(color: AppColor.c2C3E50),
                          ),
                        ),
                      ),
                      // Expanded(
                      //   child: CustomButton(
                      //     onTap: () {
                      //       editBookingRx
                      //           .editBookingTrip(
                      //             bookingName: _bookingNameController.text,
                      //             date: _dateController.text,
                      //             destination: _destinationController.text,
                      //             startTime: _startTimeController.text,
                      //             endTime: _endTimeController.text,
                      //             confirmationNumber: _numberController.text,
                      //             travelNotes: _descriptionController.text,
                      //             id: widget.id,
                      //           )
                      //           .waitingForSucess()
                      //           .then((succes) {
                      //             if (succes) {
                      //               ToastUtil.showLongToast(
                      //                 "Booking updated successfully",
                      //               );
                      //               getBookingDetailsRx.getBooking(
                      //                 id: widget.id,
                      //               );
                      //               getBookingRx.getBooking(id: widget.id);
                      //               NavigationService.goBack;
                      //             }
                      //           });
                      //     },
                      //     btnName: 'Save Changes',
                      //   ),
                      // ),
                      GestureDetector(
                        onTap: () {
                          editBookingRx
                              .editBookingTrip(
                                bookingName: _bookingNameController.text,
                                date: _dateController.text,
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
                                  getBookingRx.getBooking(id: widget.id);
                                  NavigationService.goBack;
                                }
                              });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 18.h,
                            horizontal: 20.w,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.c2C3E50,
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Center(
                            child: Text(
                              "Save Changes",
                              style: TextFontStyle.headline12w400c6C757DsfPro
                                  .copyWith(color: AppColor.cFFFFFF),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
