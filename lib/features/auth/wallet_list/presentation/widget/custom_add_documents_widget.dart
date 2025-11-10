import 'dart:developer';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class CustomAddDocumentsWidget extends StatefulWidget {
  const CustomAddDocumentsWidget({super.key});

  @override
  State<CustomAddDocumentsWidget> createState() => _CustomAddDocumentsWidgetState();
}

class _CustomAddDocumentsWidgetState extends State<CustomAddDocumentsWidget> {
  final _tripNameController = TextEditingController();

  final _destinationController = TextEditingController();

  final _startDateController = TextEditingController();

  final _endDateController = TextEditingController();

  final _confirmationController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _tripNameController.dispose();
    _destinationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              "Booking Title",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),

            UIHelper.verticalSpace(8.h),
            CustomFormField(
              hintText: "Flight to Athens",
              controller: _tripNameController,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Date",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),

            UIHelper.verticalSpace(8.h),
            CustomFormField(
              controller: _startDateController,
              hintText: "Paris, France",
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
                      _startDateController.text = formatDate(selectedDate);
                      // "${picked.year}-${picked.month}-${picked.day}";
                    });
                    log("Date $selectedDate");
                  }
                },
                child: SvgPicture.asset(Assets.icons.dateIcon),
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
              hintText: "Paris, France",
              controller: _confirmationController,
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
                        controller: _startDateController,
                        hintText: "Paris, France",
                        prefixIcon: GestureDetector(
                          onTap: () async {
                            final TimeOfDay? picked = await showTimePicker(
                              context: context,
                              initialTime: selectedTime,

                              // barrierColor: Colors.transparent,
                            );
                            if (picked != null) {
                              setState(() {
                                selectedTime = picked;
                                // Format the date if needed
                                _startDateController.text = formatedTime(
                                  selectedTime,
                                );
                                // "${picked.year}-${picked.month}-${picked.day}";
                              });
                              log("Date $selectedTime");
                            }
                          },
                          child: SvgPicture.asset(Assets.icons.tablerClock),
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
                        controller: _endDateController,
                        hintText: "Paris, France",
                        prefixIcon: GestureDetector(
                          onTap: () async {
                            final TimeOfDay? picked = await showTimePicker(
                              context: context,
                              initialTime: selectedTime,

                              // barrierColor: Colors.transparent,
                            );
                            if (picked != null) {
                              setState(() {
                                selectedTime = picked;
                                // Format the date if needed
                                _endDateController.text = formatedTime(
                                  selectedTime,
                                );
                                // "${picked.year}-${picked.month}-${picked.day}";
                              });
                              log("Date $selectedTime");
                            }
                          },
                          child: SvgPicture.asset(Assets.icons.tablerClock),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Confirmation Number",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(20.h),
            CustomFormField(
              controller: _confirmationController,
              hintText: "ABC123",
            ),
            UIHelper.verticalSpace(20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 50.h),
                Expanded(
                  child: Text(
                    "Cancel",
                    style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                      color: AppColor.c2C3E50,
                    ),
                  ),
                ),
                Expanded(
                  child: CustomButton(onTap: () {}, btnName: 'Create Booking'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
