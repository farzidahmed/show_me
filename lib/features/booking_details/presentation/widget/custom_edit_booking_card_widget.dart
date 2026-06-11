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
import 'package:intl/intl.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';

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
              if (time.isEmpty) return "";

              final parsedTime = DateFormat("HH:mm:ss").parse(time);
              return DateFormat("HH:mm").format(parsedTime);
            }

            String formatDate(String date) {
              if (date.isEmpty) return "";
              return date.split(' ').first;
            }

            _bookingNameController.text = response.data?.bookingName ?? "";
            _dateController.text = formatDate(
              response.data?.date.toString() ?? "",
            );
            _startTimeController.text = formatTime(
              response.data?.startTime ?? "",
            );
            _endTimeController.text = formatTime(response.data?.endTime ?? "");
            _locationController.text = response.data?.destination ?? "";
            _numberController.text = response.data?.confirmationNumber ?? "";
            _descriptionController.text = response.data?.travelNotes ?? "";
            return SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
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

                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,
                    Text(
                      "Booking Name *",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      hintText: "Aegean Airlines Flight A3 402",
                      controller: _bookingNameController,
                    ),
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMediumLarge,
                    Text(
                      "Date *",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),

                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      isRead: true,
                      controller: _dateController,
                      hintText: "Date",
                      prefixIcon: GestureDetector(
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );

                          if (picked != null) {
                            setState(() {
                              selectedDate = DateTime(
                                picked.year,
                                picked.month,
                                picked.day,
                              );

                              // ✅ ONLY DATE (NO TIME)
                              _dateController.text = DateFormat(
                                'yyyy-MM-dd',
                              ).format(picked);
                            });

                            log("Date: ${_dateController.text}");
                          }
                        },
                        child: SvgPicture.asset(Assets.icons.dateIcon),
                      ),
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
                                style: TextFontStyle.headline16w400c52595FsfPro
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
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceMedium,

                    Text(
                      "Destination",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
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
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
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
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomFormField(
                      hintTextStyle: TextFontStyle.headline16w300cA0A4B8sfPro
                          .copyWith(
                            fontSize: 16.sp,
                            fontStyle: FontStyle.italic,
                          ),
                      controller: _descriptionController,
                      hintText: "Notes here",
                      maxline: 3,
                    ),

                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    UIHelper.verticalSpaceSmall,
                    CustomAddButtonWIdget(
                      buttonName: "Save Changes",
                      onTap: () {
                        log("Eidt id >>>>>>>>>>>${widget.id}");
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
                                getBookingDetailsRx.getBooking(
                                  id: widget.id,
                                );
                                getBookingRx.getBooking(id: widget.id);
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
