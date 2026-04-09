import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart'
    hide Datum;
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
  bool _isDataLoaded = false;
  String? _apiFileUrl;
  getFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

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
        padding: EdgeInsets.all(24.w),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Edit Document",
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
                    "Title *",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    hintText: "US Passport",
                    controller: _titileController,
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Number",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _numberController,
                    hintText: "123456789",
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Location",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),

                  UIHelper.verticalSpace(8.h),
                  CustomFormField(
                    controller: _lcoationController,
                    hintText: "location",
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
                              "Issue Date",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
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
                                      _startDateController
                                          .text = formatDateYear(selectedDate);
                                      // "${picked.year}-${picked.month}-${picked.day}";
                                    });
                                    log("Date $selectedDate");
                                  }
                                },
                                child: SvgPicture.asset(Assets.icons.dateIcon),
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

                            UIHelper.verticalSpace(8.h),
                            CustomFormField(
                              controller: _endDateController,
                              hintText: "Paris, France",
                              prefixIcon: GestureDetector(
                                onTap: () async {
                                  final DateTime? picked = await showDatePicker(
                                    context: context,
                                    initialDate: endDate,
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2100),
                                    // barrierColor: Colors.transparent,
                                  );
                                  if (picked != null) {
                                    setState(() {
                                      endDate = picked;
                                      // Format the date if needed
                                      _endDateController.text = formatDateYear(
                                        endDate,
                                      );
                                      // "${picked.year}-${picked.month}-${picked.day}";
                                    });
                                    log("Date $endDate");
                                  }
                                },
                                child: SvgPicture.asset(Assets.icons.dateIcon),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Upload Document",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),

                  GestureDetector(
                    onTap: () {
                      getFile(); // replace/edit
                    },
                    child:
                        _apiFileUrl != null
                            ? Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(15.sp),
                              decoration: BoxDecoration(
                                color: AppColor.cEEF1F5,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.insert_drive_file, size: 20.h),
                                  UIHelper.horizontalSpace(8.w),
                                  Expanded(
                                    child: Text(
                                      _apiFileUrl!.split('/').last,
                                      style:
                                          TextFontStyle
                                              .headline14w400c3D4040sfPro,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Icon(
                                    Icons.edit,
                                    size: 18.h,
                                    color: AppColor.c2C3E50,
                                  ),
                                ],
                              ),
                            )
                            : ClipRRect(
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
                                        padding: EdgeInsets.all(15.sp),
                                        decoration: BoxDecoration(
                                          color: AppColor.cEEF1F5,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(Icons.add, size: 18.h),
                                      ),
                                      UIHelper.verticalSpace(8.h),
                                      Text(
                                        "Add Document",
                                        style: TextFontStyle
                                            .headline16w500C9A9A9AsfPro
                                            .copyWith(color: AppColor.c1A1A1A),
                                      ),
                                      UIHelper.verticalSpace(16.h),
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
                  UIHelper.verticalSpace(20.h),
                  Text(
                    "Notes",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                  CustomFormField(
                    maxline: 3,
                    controller: _descriptionController,
                    hintText: "Add any additional notes...",
                  ),
                  UIHelper.verticalSpace(20.h),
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
                        child: GestureDetector(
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
                                      _apiFileUrl != null
                                          ? File(_apiFileUrl!)
                                          : null,
                                )
                                .waitingForSucess()
                                .then((success) {
                                  if (success) {
                                    ToastUtil.showLongToast("Edited Documents");
                                    getdocumentsRx.getDocuments(id: widget.id);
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
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 18.h,
                              horizontal: 10.w,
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
                      ),
                    ],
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
