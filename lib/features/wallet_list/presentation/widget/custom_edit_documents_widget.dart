import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_docs_response.dart';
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
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/common/document_viewer_screen.dart';

class CustomEditDocumentesWidget extends StatefulWidget {
  final int id;
  final VoidCallback? onSuccess;

  const CustomEditDocumentesWidget({
    super.key,
    required this.id,
    this.onSuccess,
  });

  @override
  State<CustomEditDocumentesWidget> createState() =>
      _CustomEditDocumentesWidgetState();
}

class _CustomEditDocumentesWidgetState
    extends State<CustomEditDocumentesWidget> {
  final _titileController = TextEditingController();

  final _descriptionController = TextEditingController();
  final _numberController = TextEditingController();

  final _startDateController = TextEditingController();

  final _endDateController = TextEditingController();
  final _lcoationController = TextEditingController();

  final _confirmationController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  DateTime endDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  final bool _isDataLoaded = false;
  String? _apiFileUrl;
  Future<void> getFile() async {
    FilePickerResult? result = await FilePicker.pickFiles();

    if (result != null) {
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
    _titileController.dispose();
    _descriptionController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _confirmationController.dispose();
    _lcoationController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  // @override
  // void initState() {
  //   super.initState();
  //   _titileController.text = widget.title ?? "";
  //   _numberController.text = widget.number ?? "";
  //   _startDateController.text =
  //       widget.issueDate != null
  //           ? DateFormat('yyyy-MM-dd').format(
  //             DateFormat('dd MMMM, yyyy').parse(widget.issueDate!),
  //           )
  //           : "";
  //   _endDateController.text =
  //       widget.expiryDate != null
  //           ? DateFormat('yyyy-MM-dd').format(
  //             DateFormat('dd MMMM, yyyy').parse(widget.expiryDate!),
  //           )
  //           : "";
  //   _lcoationController.text = widget.location ?? "";
  //   _descriptionController.text = widget.notes ?? "";
  //   _apiFileUrl = widget.file;
  // }

  @override
  Widget build(BuildContext context) {
    log("Edit documents id is >>>>>>>>>>${widget.id}");
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        // padding: EdgeInsets.all(24.w),
        child: StreamBuilder(
          stream: getdocumentsPersonRx.getTripDetailsStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapShot.hasData) {
              PersonDocsResponse response = snapShot.data;
              final specialMoment = response.data!.firstWhere(
                (element) => element.id == widget.id,
                orElse: () => Datum(),
              );
              _titileController.text = specialMoment.title ?? "";
              _numberController.text = specialMoment.number ?? "";
              _startDateController.text =
                  specialMoment.issueDate != null
                      ? DateFormat('yyyy-MM-dd').format(
                        DateFormat(
                          'dd MMMM, yyyy',
                        ).parse(specialMoment.issueDate!),
                      )
                      : "";
              _endDateController.text =
                  specialMoment.expiryDate != null
                      ? DateFormat('yyyy-MM-dd').format(
                        DateFormat(
                          'dd MMMM, yyyy',
                        ).parse(specialMoment.expiryDate!),
                      )
                      : "";
              _lcoationController.text = specialMoment.location ?? "";
              _descriptionController.text = specialMoment.notes ?? "";
              _apiFileUrl = specialMoment.file;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       "Edit Document",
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
                  // // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  // UIHelper.verticalSpaceMediumLarge,
                  Text(
                    "Title *",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),

                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    hintText: "US Passport",
                    controller: _titileController,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Number",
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
                    "Location",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),

                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    controller: _lcoationController,
                    hintText: "Location",
                  ),

                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Row(
                    spacing: 8.w,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Issue Date ",
                              style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),
                            UIHelper.verticalSpaceSmall,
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
                                  // hintTextStyle: TextFontStyle
                                  //     .headline16w300cA0A4B8sfPro
                                  //     .copyWith(fontSize: 12.sp),
                                  // style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  //     .copyWith(
                                  //       // fontSize: 12.sp,
                                  //       // overflow: TextOverflow.ellipsis,
                                  //     ),
                                  isRead: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    vertical: 16.h,
                                  ),
                                  fillColor: AppColor.cFFFFFF,
                                  textInputAction: TextInputAction.next,
                                  controller: _startDateController,
                                  hintText: "Issue Date",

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
                              "Expired Date ",
                              style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),
                            UIHelper.verticalSpaceSmall,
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
                                  // hintTextStyle: TextFontStyle
                                  //     .headline16w300cA0A4B8sfPro
                                  //     .copyWith(fontSize: 12.sp),
                                  // style: TextFontStyle.headline14w500c1A1A1AsfPro
                                  //     .copyWith(
                                  //       // fontSize: 12.sp,
                                  //       // overflow: TextOverflow.ellipsis,
                                  //     ),
                                  isRead: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    vertical: 16.h,
                                  ),
                                  fillColor: AppColor.cFFFFFF,
                                  textInputAction: TextInputAction.next,
                                  controller: _endDateController,
                                  hintText: "Expired Date",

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
                    "Upload Document",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                  UIHelper.verticalSpaceSmall,

                  _apiFileUrl != null
                      ? Container(
                        width: double.infinity,
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        padding: EdgeInsets.all(16.sp),
                        decoration: BoxDecoration(
                          color: AppColor.cEEF1F5,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  // Open Preview
                                  final fileUrl = _apiFileUrl ?? "";
                                  if (fileUrl.isNotEmpty) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) => DocumentViewerScreen(
                                              fileUrl: fileUrl,
                                              title:
                                                  _titileController
                                                          .text
                                                          .isNotEmpty
                                                      ? _titileController.text
                                                      : "Document",
                                            ),
                                      ),
                                    );
                                  }
                                },
                                child: Row(
                                  children: [
                                    Icon(Icons.insert_drive_file, size: 20.h),
                                    UIHelper.horizontalSpaceSmall,
                                    Expanded(
                                      child: Text(
                                        _apiFileUrl!.split('/').last,
                                        style:
                                            TextFontStyle
                                                .headline14w400c3D4040sfPro,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                getFile(); // replace/edit
                              },
                              child: Icon(
                                Icons.edit,
                                size: 18.h,
                                color: AppColor.c2C3E50,
                              ),
                            ),
                          ],
                        ),
                      )
                      : GestureDetector(
                        onTap: () {
                          getFile(); // upload new
                        },
                        child: ClipRRect(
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
                                    "Upload passports, visas, insurance, or other travel documents",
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
                        ),
                      ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Notes",
                    style: TextFontStyle.headline14w500c1A1A1AsfPro,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  CustomFormField(
                    maxline: 3,
                    controller: _descriptionController,
                    hintText: "Add any additional notes...",
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  CustomAddButtonWIdget(
                    buttonName: "Save Changes",
                    onTap: () {
                      editDocumentsRx
                          .editDocuments(
                            title: _titileController.text,
                            number: _numberController.text,
                            issueDate: _startDateController.text,
                            expiryDate: _endDateController.text,
                            
                            location: _lcoationController.text,
                            notes: _descriptionController.text,
                            id: widget.id,
                            file:
                                _apiFileUrl != null ? File(_apiFileUrl!) : null,
                          )
                          .waitingForSucess()
                          .then((success) {
                            if (success) {
                              ToastUtil.showLongToast("Edited Documents");
                              //  getdocumentsRx.getDocuments(id: widget.id);
                              getPersonRx.getPerson();
                              if (widget.onSuccess != null) {
                                widget.onSuccess!();
                              }
                              NavigationService.goBack;
                            }
                          });
                      // log(
                      //   "documents file is >>>>>>>>>>>>>>>>>>>>>>>>>>>>>${widget.file}",
                      // );
                    },
                  ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
