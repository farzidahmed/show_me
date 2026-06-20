import 'dart:developer';
import 'dart:io';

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
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class CustomAddDocumentsWidget extends StatefulWidget {
  final int id;
  const CustomAddDocumentsWidget({super.key, required this.id});

  @override
  State<CustomAddDocumentsWidget> createState() =>
      _CustomAddDocumentsWidgetState();
}

class _CustomAddDocumentsWidgetState extends State<CustomAddDocumentsWidget> {
  final _tripNameController = TextEditingController();

  final _descriptionController = TextEditingController();
  final _numberController = TextEditingController();

  final _startDateController = TextEditingController();

  final _endDateController = TextEditingController();

  final _confirmationController = TextEditingController();
  final _locationController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  DateTime endDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  File? _file;
  final _formKey = GlobalKey<FormState>();

  Future<void> getFile() async {
    FilePickerResult? result = await FilePicker.pickFiles();

    if (result != null) {
      final file = File(result.files.single.path!);
      _file = file;
      setState(() {});
    } else {
      // User canceled the picker
      // You can show snackbar or fluttertoast
      // here like this to show warning to user
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select file')));
    }
  }

  @override
  void dispose() {
    _tripNameController.dispose();
    _descriptionController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _confirmationController.dispose();
    _numberController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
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
                      "Add Document",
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
                UIHelper.verticalSpaceMediumLarge,

                Text(
                  "Title *",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),

                UIHelper.verticalSpaceSmall,
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  hintText: "US Passport",
                  controller: _tripNameController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Title is required";
                    }
                    return null;
                  },
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Number",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),

                UIHelper.verticalSpaceSmall,
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  controller: _numberController,
                  hintText: "123456789",
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Location",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),

                UIHelper.verticalSpaceSmall,
                CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  controller: _locationController,
                  hintText: "Location",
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
                            "Issue Date",
                            style: TextFontStyle.headline16w400c52595FsfPro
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
                                fillColor: AppColor.cFFFFFF,
                                // hintTextStyle: TextFontStyle
                                //     .headline16w300cA0A4B8sfPro
                                //     .copyWith(fontSize: 12.sp),
                                style: TextFontStyle.headline14w400c52595FsfPro
                                    .copyWith(fontSize: 12.sp),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                  vertical: 16.h,
                                ),
                                isRead: true,
                                textInputAction: TextInputAction.next,
                                controller: _startDateController,
                                hintText: "Issue Date",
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
                            "Expiry Date",
                            style: TextFontStyle.headline16w400c52595FsfPro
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
                                // hintTextStyle: TextFontStyle
                                //     .headline16w300cA0A4B8sfPro
                                //     .copyWith(fontSize: 12.sp),
                                style: TextFontStyle.headline14w400c52595FsfPro
                                    .copyWith(fontSize: 12.sp),
                                // contentPadding: EdgeInsets.symmetric(
                                //   horizontal: 4.w,
                                //   // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                //   vertical: 16.h,
                                // ),
                                isRead: true,
                                textInputAction: TextInputAction.next,
                                controller: _endDateController,
                                hintText: "Expiry Date",
                                // validator: (value) {
                                //   if (value == null || value.isEmpty) {
                                //     return "End date is required";
                                //   }
                                //   return null;
                                // },
                                prefixIcon: Padding(
                                  padding: EdgeInsets.all(4.sp),
                                  child: SvgPicture.asset(
                                    Assets.icons.dateIcon,
                                    width: 12.w,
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
                  "Upload Document",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceSmall,

                GestureDetector(
                  onTap: () {
                    getFile();
                  },
                  child:
                      _file == null
                          ? ClipRRect(
                            borderRadius: BorderRadius.circular(14.r),
                            child: DottedBorder(
                              options: RectDottedBorderOptions(
                                dashPattern: [5, 3],
                                strokeWidth: 1.5,

                                color: AppColor.cE2E5F0,
                              ),
                              child: Container(
                                padding: EdgeInsets.all(16.sp),
                                decoration: BoxDecoration(
                                  color: AppColor.cFFFFFF,
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                      padding: EdgeInsets.all(16.sp),
                                      decoration: BoxDecoration(
                                        color: AppColor.cEEF1F5,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.add, size: 18.h),
                                    ),
                                    UIHelper.verticalSpaceSmall,
                                    Text(
                                      "Add Document",
                                      style: TextFontStyle
                                          .headline16w500C9A9A9AsfPro
                                          .copyWith(color: AppColor.c1A1A1A),
                                    ),
                                    UIHelper.verticalSpaceMedium,
                                    Text(
                                      "Upload travel documents",
                                      style: TextFontStyle
                                          .headline14w400c3D4040sfPro
                                          .copyWith(
                                            fontWeight: FontWeight.w200,
                                            color: AppColor.c6C757D,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                          : Container(
                            width: double.infinity,
                            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                            padding: EdgeInsets.all(16.sp),
                            decoration: BoxDecoration(color: AppColor.cEEF1F5),
                            child: Text(
                              _file != null ? _file!.path.split("/").last : "",
                            ),
                          ),
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Notes",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                CustomFormField(
                  maxline: 3,
                  controller: _descriptionController,
                  hintText: "Add Notes",
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                CustomAddButtonWIdget(
                  // fontSize: 12,
                  buttonName: "Add Document",
                  onTap: () {
                    if (!_formKey.currentState!.validate()) return;
                    log("Memberid>>>>>>>>>>>>>${widget.id}");
                    addDocumentsRx
                        .addDocumemts(
                          title: _tripNameController.text,
                          number: _numberController.text,
                          issueDate: _startDateController.text,
                          expiryDate: _endDateController.text,
                          notes: _descriptionController.text,
                          location: _locationController.text,
                          file: _file,
                          id: widget.id,
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            getdocumentsPersonRx.getDocuments(id: widget.id);
                            // getdocumentsRx.getDocuments();
                            NavigationService.goBack;
                            ToastUtil.showLongToast(
                              "Documents added successfully",
                            );
                          }
                        });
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
