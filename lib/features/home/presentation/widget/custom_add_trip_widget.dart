import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/iamge_picker.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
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

class CustomAddTripWidget extends StatefulWidget {
  const CustomAddTripWidget({super.key});

  @override
  State<CustomAddTripWidget> createState() => _CustomAddTripWidgetState();
}

class _CustomAddTripWidgetState extends State<CustomAddTripWidget> {
  final _tripNameController = TextEditingController();
  final _destinationController = TextEditingController();
  final _startDateController = TextEditingController();
  final _endDateController = TextEditingController();
  final _descriptionController = TextEditingController();

  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  final _formKey = GlobalKey<FormState>();
  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    _tripNameController.dispose();
    _destinationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add New Trip",
                    style: TextFontStyle.headline20w600c2C3E50fPro,
                  ),
                  GestureDetector(
                    onTap: () {
                      NavigationService.goBack;
                    },
                    child: const Icon(Icons.close),
                  ),
                ],
              ),
              UIHelper.verticalSpace(28.h),
              Text(
                "Trip Image",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              ValueListenableBuilder(
                valueListenable: imagePath,
                builder: (BuildContext context, value, Widget? child) {
                  return value == null
                      ? GestureDetector(
                        onTap: () {
                          showPickImageBottomSheet(context, imagePath);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: 47.h,
                            horizontal: 50.w,
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.cFFFFFF,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(color: AppColor.cE2E5F0),
                          ),
                          child: Column(
                            // DESIGN DOC FIX — Issue #5:
                            // Previously the image upload area only showed an icon
                            // with no helper text. The design spec (matching Add Expense
                            // modal) requires a label "Tap to add a cover photo" beneath
                            // the icon so the action is self-evident to users.
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.all(12.sp),
                                decoration: const BoxDecoration(
                                  color: AppColor.cEEF1F5,
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  Assets.icons.albumsIcon2,
                                  width: 24.w,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              // Helper label — tells users to tap to upload a photo
                              Text(
                                "Tap to add a cover photo",
                                style: TextFontStyle.headline14w400c6C757DsfPro
                                    .copyWith(color: AppColor.c6C757D),
                              ),
                            ],
                          ),
                        ),
                      )
                      : GestureDetector(
                        onTap: () {
                          showPickImageBottomSheet(context, imagePath);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14.r),
                          child: Image.file(
                            File(value.path),
                            width: 300.w,
                            height: 150.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                },
              ),
              UIHelper.verticalSpace(20.h),
              Text(
                "Trip Name *",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                textInputAction: TextInputAction.next,
                hintText: "Summer in Paris ",
                controller: _tripNameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Trip name is required";
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(28.h),
              Text(
                "Destination *",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                controller: _destinationController,
                hintText: "Paris, France",
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Destination is required";
                  }
                  return null;
                },
              ),

              UIHelper.verticalSpace(20.h),
              Row(
                spacing: 8.w,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Start Date *",
                          style: TextFontStyle.headline16w400c52595FsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                        ),
                        UIHelper.verticalSpace(8.h),
                        GestureDetector(
                          onTap: () {
                            DateTime initialDate = DateTime.now();
                            DateTime maxDate = DateTime(2030);

                            if (_startDateController.text.isNotEmpty) {
                              try {
                                initialDate = DateTime.parse(
                                  _startDateController.text,
                                );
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
                              minimumDate: DateTime(2020),
                              maximumDate: maxDate,
                              onDatePicked: (date) {
                                final formatted = DateFormat(
                                  "yyyy-MM-dd",
                                ).format(date);

                                // ✅ show picked date in text field
                                _startDateController.text = formatted;

                                log("Picked Start Date: $formatted");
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
                              isRead: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 4.w,
                                vertical: 14.h,
                              ),
                              textInputAction: TextInputAction.next,
                              controller: _startDateController,
                              hintText: "Start Date",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Start date is required";
                                }
                                return null;
                              },
                              prefixIcon: SvgPicture.asset(
                                Assets.icons.dateIcon,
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
                          "End Date *",
                          style: TextFontStyle.headline16w400c52595FsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                        ),
                        UIHelper.verticalSpace(8.h),
                        GestureDetector(
                          onTap: () {
                            DateTime minDate = DateTime(2020);
                            DateTime initialDate = DateTime.now();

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
                                if (!parsedEnd.isBefore(minDate)) {
                                  initialDate = parsedEnd;
                                }
                              } catch (e) {}
                            }

                            showAppleStyleDatePicker(
                              context: context,
                              initialDate: initialDate,
                              minimumDate: minDate,
                              maximumDate: DateTime(2030),
                              onDatePicked: (date) {
                                final formatted = DateFormat(
                                  "yyyy-MM-dd",
                                ).format(date);

                                // ✅ show picked date in text field
                                _endDateController.text = formatted;

                                log("Picked End Date: $formatted");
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
                              isRead: true,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 4.w,
                                vertical: 14.h,
                              ),
                              textInputAction: TextInputAction.next,
                              controller: _endDateController,
                              hintText: "End Date",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "End date is required";
                                }
                                return null;
                              },
                              prefixIcon: SvgPicture.asset(
                                Assets.icons.dateIcon,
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
                "Description",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(20.h),
              CustomFormField(
                textInputAction: TextInputAction.done,
                controller: _descriptionController,
                hintText: "Add notes about your trip...",
                maxline: 3,
              ),
              UIHelper.verticalSpace(20.h),
              CustomAddButtonWIdget(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    addTripRx
                        .addTrip(
                          tripName: _tripNameController.text,
                          destination: _destinationController.text,
                          startDate: _startDateController.text,
                          endDate: _endDateController.text,
                          description: _descriptionController.text,
                          image:
                              imagePath.value == null
                                  ? null
                                  : File(imagePath.value!.path),
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            getTripRx.getTrip(status: "current");
                            getTripRx.getTrip(status: "upcoming");
                            getTripRx.getTrip(status: "past");
                            ToastUtil.showLongToast("Trip Added Successfully");
                            NavigationService.goBack;
                          }
                        });
                  }
                },
                buttonName: "Create Trip",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomAddButtonWIdget extends StatelessWidget {
  final VoidCallback onTap;
  final String buttonName;
  final int? fontSize;
  const CustomAddButtonWIdget({
    super.key,
    required this.onTap,
    required this.buttonName,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Spacer(),
        GestureDetector(
          onTap: () {
            NavigationService.goBack;
          },
          child: Text(
            "Cancel",

            style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
              color: AppColor.c2C3E50,
            ),
          ),
        ),

        UIHelper.horizontalSpace(28.w),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 20.w),
            decoration: BoxDecoration(
              color: AppColor.c2C3E50,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Center(
              child: Text(
                buttonName,
                style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                  color: AppColor.cFFFFFF,
                  fontSize: fontSize?.sp ?? 14.sp,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
