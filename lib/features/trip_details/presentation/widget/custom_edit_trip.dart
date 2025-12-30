import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/common/iamge_picker.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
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

class CustomEditTripWidget extends StatefulWidget {
  final int id;
  const CustomEditTripWidget({super.key, required this.id});

  @override
  State<CustomEditTripWidget> createState() => _CustomEditTripWidgetState();
}

class _CustomEditTripWidgetState extends State<CustomEditTripWidget> {
  final _tripNameController = TextEditingController();

  final _destinationController = TextEditingController();

  final _startDateController = TextEditingController();

  final _endDateController = TextEditingController();

  final _descriptionController = TextEditingController();
  // final _destinationController = TextEditingController();
  final _inviteMemberController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    _tripNameController.dispose();
    _destinationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _descriptionController.dispose();
    _inviteMemberController.dispose();
    super.dispose();
  }

  String selectedPermission = "view";
  @override
  Widget build(BuildContext context) {
    log("Edit trip id is ${widget.id}");
    return StreamBuilder(
      stream: getTripDetailsRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        } else if (snapShot.hasData) {
          TripDetailsResponse response = snapShot.data;
          // String formatDate(String? dateString) {
          //   if (dateString == null || dateString.isEmpty) {
          //     return "";
          //   }

          //   try {
          //     DateTime date = DateTime.parse(dateString);
          //     return DateFormat('MMM dd, yyyy').format(date);
          //   } catch (e) {
          //     return dateString;
          //   }
          // }

          _tripNameController.text = response.data?.tripName ?? "";
          _destinationController.text = response.data?.description ?? "";
          _startDateController.text =
              response.data?.startDate != null
                  ? DateFormat('yyyy-MM-dd').format(response.data!.startDate!)
                  : "";
          _endDateController.text =
              response.data?.endDate != null
                  ? DateFormat('yyyy-MM-dd').format(response.data!.endDate!)
                  : "";
          _destinationController.text = response.data?.destination ?? "";
          _descriptionController.text = response.data?.description ?? "";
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
                        "Edit Trip Detail",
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
                    "Trip Image (optional)",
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
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: CustomNetworkImage(
                                height: 200.r,
                                borderRadius: 12.r,
                                urls: response.data?.image ?? "",
                              ),
                            ),
                          )
                          : ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(14.r),
                              topRight: Radius.circular(14.r),
                            ),
                            child: Image.file(
                              File(value.path),
                              width: 300.w,
                              height: 150.h,
                              fit: BoxFit.cover,
                            ),
                          );
                    },
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Trip Name",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    hintText: "Summer in Paris",
                    controller: _tripNameController,
                  ),
                  UIHelper.verticalSpace(28.h),
                  Text(
                    "Destination",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    hintText: "Paris, France",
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
                              "Start Date",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpace(8.h),
                            GestureDetector(
                              onTap: () {
                                showAppleStyleDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  minimumDate: DateTime(2020),
                                  maximumDate: DateTime(2030),
                                  onDatePicked: (date) {
                                    final formatted = DateFormat(
                                      "yyyy-MM-dd",
                                    ).format(date);

                                    // ✅ show picked date in text field
                                    _startDateController.text = formatted;

                                    log("Picked End Date: $formatted");
                                  },
                                );
                              },
                              child: AbsorbPointer(
                                child: CustomFormField(
                                  isRead: true,
                                  textInputAction: TextInputAction.next,
                                  controller: _startDateController,
                                  hintText: "Start Date",
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return "Start date is required";
                                  //   }
                                  //   return null;
                                  // },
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
                              "End Date",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpace(8.h),
                            GestureDetector(
                              onTap: () {
                                showAppleStyleDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  minimumDate: DateTime(2020),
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
                                  isRead: true,
                                  textInputAction: TextInputAction.next,
                                  controller: _endDateController,
                                  hintText: "Start Date",
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return "Start date is required";
                                  //   }
                                  //   return null;
                                  // },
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
                    "Description (optional)",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                  CustomFormField(
                    controller: _descriptionController,
                    hintText: "Add notes about your trip...",
                    maxline: 3,
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Invite Members (optional)",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) {
                      inviteMemberRx
                          .inviteMember(
                            email: _inviteMemberController.text,
                            id: widget.id,
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              ToastUtil.showLongToast("Invite friend");
                            }
                          });
                    },
                    hintText: "Email",
                    controller: _inviteMemberController,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        log("invite members");
                        inviteMemberRx
                            .inviteMember(
                              email: _inviteMemberController.text,
                              id: widget.id,
                            )
                            .waitingForSucess()
                            .then((success) {
                              if (success) {
                                ToastUtil.showLongToast("Invite friend");
                              }
                            });
                      },
                      child: Container(
                        margin: EdgeInsets.all(4.sp),
                        padding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 16.w,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.c2C3E50,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          "Invite",
                          style: TextFontStyle.headline16w500C9A9A9AsfPro
                              .copyWith(color: AppColor.cFFFFFF),
                        ),
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(10.h),
                  Container(
                    margin: EdgeInsets.only(top: 12.h),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    // padding: EdgeInsets.all(17.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColor.cFFFFFF,
                      border: Border.all(color: AppColor.cE2E5F0),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        /// User name / email
                        Expanded(
                          child: Text(
                            "saima123@gmail.com",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextFontStyle.headline16w400c52595FsfPro
                                .copyWith(color: AppColor.c6C757D),
                          ),
                        ),

                        /// Permission dropdown
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedPermission,
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: AppColor.c6C757D,
                            ),
                            onChanged: (String? value) {
                              if (value == null) return;
                              setState(() {
                                selectedPermission = value;
                              });
                            },
                            items: const [
                              DropdownMenuItem(
                                value: "view",
                                child: Text("Can View"),
                              ),
                              DropdownMenuItem(
                                value: "edit",
                                child: Text("Can Edit"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // StreamBuilder(
                  //   stream: getMemberListRx.getBookingStream,
                  //   builder: (context, snapShot) {
                  //     if (snapShot.connectionState == ConnectionState.waiting) {
                  //       return SizedBox.shrink();
                  //     } else if (snapShot.hasData) {
                  //       MemberListResponse response = snapShot.data;
                  //       return ListView.builder(
                  //         shrinkWrap: true,
                  //         physics: NeverScrollableScrollPhysics(),
                  //         itemCount: 2,
                  //         itemBuilder: (context, index) {
                  //           return Container(
                  //             margin: EdgeInsets.only(top: 12.h),
                  //             padding: EdgeInsets.symmetric(horizontal: 12.w),
                  //             // padding: EdgeInsets.all(17.sp),
                  //             decoration: BoxDecoration(
                  //               borderRadius: BorderRadius.circular(12.r),
                  //               color: AppColor.cFFFFFF,
                  //               border: Border.all(color: AppColor.cE2E5F0),
                  //             ),
                  //             child: Row(
                  //               mainAxisAlignment:
                  //                   MainAxisAlignment.spaceBetween,
                  //               children: [
                  //                 /// User name / email
                  //                 Expanded(
                  //                   child: Text(
                  //                     "saima123@gmail.com",
                  //                     maxLines: 1,
                  //                     overflow: TextOverflow.ellipsis,
                  //                     style: TextFontStyle
                  //                         .headline16w400c52595FsfPro
                  //                         .copyWith(color: AppColor.c6C757D),
                  //                   ),
                  //                 ),

                  //                 /// Permission dropdown
                  //                 DropdownButtonHideUnderline(
                  //                   child: DropdownButton<String>(
                  //                     value: selectedPermission,
                  //                     icon: Icon(
                  //                       Icons.keyboard_arrow_down_rounded,
                  //                       color: AppColor.c6C757D,
                  //                     ),
                  //                     onChanged: (String? value) {
                  //                       if (value == null) return;
                  //                       setState(() {
                  //                         selectedPermission = value;
                  //                       });
                  //                     },
                  //                     items: const [
                  //                       DropdownMenuItem(
                  //                         value: "view",
                  //                         child: Text("Can View"),
                  //                       ),
                  //                       DropdownMenuItem(
                  //                         value: "edit",
                  //                         child: Text("Can Edit"),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           );
                  //         },
                  //       );
                  //     } else {
                  //       return SizedBox.shrink();
                  //     }
                  //   },
                  // ),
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
                      Expanded(
                        child: CustomButton(
                          onTap: () {
                            editTripRx
                                .editTrip(
                                  tirpName: _tripNameController.text,
                                  destination: _destinationController.text,
                                  startDate: _startDateController.text,
                                  endDate: _endDateController.text,
                                  description: _descriptionController.text,
                                  id: widget.id,
                                  image:
                                      imagePath.value != null
                                          ? File(imagePath.value!.path)
                                          : null,
                                )
                                .waitingForSucess()
                                .then((success) {
                                  if (success) {
                                    NavigationService.goBack;
                                    ToastUtil.showLongToast("Trip updated");

                                    getTripDetailsRx.getTripDetails(
                                      id: widget.id,
                                    );
                                    getTripRx.getTrip(status: "current");
                                    getTripRx.getTrip(status: "upcoming");

                                    // Current

                                    // Past
                                    getTripRx.getTrip(status: "past");
                                    // getTripRx.getTrip(status: status)
                                  }
                                });
                            log("Trip images>>>>>>>>${imagePath.value?.path}");
                          },
                          btnName: 'Save',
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
