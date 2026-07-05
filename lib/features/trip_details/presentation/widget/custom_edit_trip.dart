import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/common/iamge_picker.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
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
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Text(
                  //   "Edit Trip Details",
                  //   style: TextFontStyle.headline20w600c2C3E50fPro,
                  // ),
                  // GestureDetector(
                  //   onTap: () {
                  //     NavigationService.goBack;
                  //   },
                  //   child: Icon(Icons.close),
                  // ),
                  // // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  // UIHelper.verticalSpaceMediumLarge,
                  Text(
                    "Trip Image",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                  UIHelper.verticalSpaceSmall,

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
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                height: 176.h,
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
                              width: double.infinity,
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              height: 176.h,
                              fit: BoxFit.cover,
                            ),
                          );
                    },
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Trip Name *",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),

                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    hintText: "Summer in Paris",
                    controller: _tripNameController,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Destination",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),

                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    hintText: "Paris, France",
                    controller: _destinationController,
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
                              "Start Date *",
                              style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpaceSmall,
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
                                  // hintTextStyle: TextFontStyle
                                  //     .headline16w300cA0A4B8sfPro
                                  //     .copyWith(fontSize: 12.sp),
                                  // style: TextFontStyle
                                  //     .headline14w400c52595FsfPro
                                  //     .copyWith(
                                  //       fontSize: 12.sp,
                                  //       overflow: TextOverflow.ellipsis,
                                  //     ),
                                  isRead: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    vertical: 16.h,
                                  ),
                                  textInputAction: TextInputAction.next,
                                  controller: _startDateController,
                                  hintText: "Start Date",
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return "Start date is required";
                                  //   }
                                  //   return null;
                                  // },
                                  prefixIcon: Padding(
                                    padding: EdgeInsets.all(4.sp),
                                    child: SvgPicture.asset(
                                      Assets.icons.dateIcon,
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
                              "End Date *",
                              style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),

                            UIHelper.verticalSpaceSmall,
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
                                  hintTextStyle:
                                      TextFontStyle.headline16w300cA0A4B8sfPro,
                                  // .copyWith(fontSize: 12.sp),
                                  // style: TextFontStyle
                                  //     .headline14w400c52595FsfPro
                                  //     .copyWith(
                                  //       fontSize: 12.sp,
                                  //       overflow: TextOverflow.ellipsis,
                                  //     ),
                                  isRead: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    vertical: 16.h,
                                  ),
                                  textInputAction: TextInputAction.next,
                                  controller: _endDateController,
                                  hintText: "End Date",
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return "Start date is required";
                                  //   }
                                  //   return null;
                                  // },
                                  prefixIcon: Padding(
                                    padding: EdgeInsets.all(4.sp),
                                    child: SvgPicture.asset(
                                      Assets.icons.dateIcon,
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
                    "Description",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    controller: _descriptionController,
                    hintText: "Add notes about your trip...",
                    maxline: 3,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Invite Members",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),

                  UIHelper.verticalSpaceSmall,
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
                        padding: EdgeInsets.only(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          top: 13.h,
                          bottom: 12.w,
                          right: 17.w,
                          left: 23.w,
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

                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  // UIHelper.verticalSpaceSmall,
                  StreamBuilder(
                    stream: getMemberListRx.getBookingStream,
                    builder: (context, snapShot) {
                      if (snapShot.connectionState == ConnectionState.waiting) {
                        return SizedBox.shrink();
                      } else if (snapShot.hasData) {
                        MemberListResponse response = snapShot.data;
                        return Column(
                          children: List.generate(response.data?.length ?? 0, (
                            index,
                          ) {
                            final data = response.data?[index];
                            return Container(
                              height: 52.h,
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              margin: EdgeInsets.only(top: 8.h),
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.r),
                                color: AppColor.cFFFFFF,
                                border: Border.all(color: AppColor.cE2E5F0),
                              ),
                              child: Row(
                                spacing: 3.w,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      data?.fullName ?? "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextFontStyle
                                          .headline16w400c52595FsfPro
                                          .copyWith(color: AppColor.c6C757D),
                                    ),
                                  ),
                                  DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: selectedPermission,
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: AppColor.c6C757D,
                                      ),
                                      onChanged: (String? value) {
                                        if (value == null) return;
                                        accessMemberRx
                                            .accessMember(
                                              permission: value,
                                              userId: data?.userId ?? "",
                                              id: widget.id,
                                            )
                                            .waitingForSucess()
                                            .then((success) {
                                              if (success) {
                                                setState(() {
                                                  selectedPermission = value;
                                                });
                                              } else {
                                                ToastUtil.showShortToast(
                                                  "This user is not invited to the trip",
                                                );
                                              }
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
                            );
                          }),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceSmall,
                  // CustomProfileTileWidget(
                  //   titile: "Delete Trip",
                  //   img: Assets.icons.deleteIcons,
                  //   color: AppColor.cFF5C5C,
                  //   ontap: () {
                  //     // NavigationService.goBack;
                  //     showCustomDialog(
                  //       context: context,
                  //       titile: 'Delete?',
                  //       subTitile: 'Are you sure you want to delete this trip?',
                  //       confirmButtonName: 'Yes, Delete Trip',
                  //       cancleButtonName: 'No, Cancel',
                  //       img: '',
                  //       yesTap: () {
                  //         deleleteTripRx
                  //             .deleteTrip(id: widget.id)
                  //             .waitingForSucess()
                  //             .then((success) {
                  //               if (success) {
                  //                 getTripRx.getTrip(status: "current");
                  //                 getTripRx.getTrip(status: "upcoming");
                  //                 getTripRx.getTrip(status: "past");
                  //                 ToastUtil.showLongToast("Remove Trip");
                  //                 getExpenseRx.getExpense();
                  //                 NavigationService.navigateToReplacementUntil(
                  //                   Routes.navigationScreen,
                  //                 );
                  //               }
                  //             });
                  //       },
                  //       noTap: () {
                  //         NavigationService.goBack;
                  //       },
                  //     );
                  //   },
                  // ),
                  InkWell(
                    onTap: () {
                      showCustomDialog(
                        context: context,
                        titile: 'Delete?',
                        subTitile: 'Are you sure you want to delete this trip?',
                        confirmButtonName: 'Yes, Delete Trip',
                        cancleButtonName: 'No, Cancel',
                        img: '',
                        yesTap: () {
                          deleleteTripRx
                              .deleteTrip(id: widget.id)
                              .waitingForSucess()
                              .then((success) {
                                if (success) {
                                  getTripRx.getTrip(status: "current");
                                  getTripRx.getTrip(status: "upcoming");
                                  getTripRx.getTrip(status: "past");
                                  ToastUtil.showLongToast("Remove Trip");
                                  getExpenseRx.getExpense();
                                  NavigationService.navigateToReplacementUntil(
                                    Routes.navigationScreen,
                                  );
                                }
                              });
                        },
                        noTap: () {
                          NavigationService.goBack;
                        },
                      );
                    },
                    child: Container(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                      width: double.infinity,
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      height: 52.h,
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        // color: AppColor.primaryCOlor,
                        color: AppColor.c2C3E50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Row(
                        spacing: 12.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(Assets.icons.deleteIcons),
                          Text(
                            "Delete Trip",
                            style: TextFontStyle.headline16w500cFFFFFFsfPro
                                .copyWith(color: AppColor.cFF5C5C),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  //     SizedBox(width: 48.h),
                  //     Expanded(
                  //       child: GestureDetector(
                  //         onTap: () {
                  //           NavigationService.goBack;
                  //         },
                  //         child: Text(
                  //           "Cancel",
                  //           style: TextFontStyle.headline16w500C9A9A9AsfPro
                  //               .copyWith(color: AppColor.c2C3E50),
                  //         ),
                  //       ),
                  //     ),
                  //     Expanded(
                  //       child: CustomButton(
                  //         onTap: () {
                  //           editTripRx
                  //               .editTrip(
                  //                 tirpName: _tripNameController.text,
                  //                 destination: _destinationController.text,
                  //                 startDate: _startDateController.text,
                  //                 endDate: _endDateController.text ?? "",
                  //                 description: _descriptionController.text,
                  //                 id: widget.id,
                  //                 image:
                  //                     imagePath.value != null
                  //                         ? File(imagePath.value!.path)
                  //                         : null,
                  //               )
                  //               .waitingForSucess()
                  //               .then((success) {
                  //                 if (success) {
                  //                   NavigationService.goBack;
                  //                   ToastUtil.showLongToast("Trip updated");

                  //                   getTripDetailsRx.getTripDetails(
                  //                     id: widget.id,
                  //                   );
                  //                   getTripRx.getTrip(status: "current");
                  //                   getTripRx.getTrip(status: "upcoming");

                  //                   // Current

                  //                   // Past
                  //                   getTripRx.getTrip(status: "past");
                  //                   // getTripRx.getTrip(status: status)
                  //                 }
                  //               });
                  //           log("Trip images>>>>>>>>${imagePath.value?.path}");
                  //         },
                  //         btnName: 'Save',
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  CustomAddButtonWIdget(
                    fontSize: 16,
                    buttonName: "Save Changes",
                    onTap: () {
                      editTripRx
                          .editTrip(
                            tirpName: _tripNameController.text,
                            destination: _destinationController.text,
                            startDate: _startDateController.text,
                            endDate: _endDateController.text ?? "",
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

                              getTripDetailsRx.getTripDetails(id: widget.id);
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
