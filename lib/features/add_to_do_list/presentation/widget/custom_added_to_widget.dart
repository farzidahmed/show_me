import 'dart:developer';

import 'package:claradonaldson_app/common/custom_dialog_button_widget.dart';
import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/person_reponse.dart';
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

class CustomAddedToWidget extends StatefulWidget {
  final int id;
  const CustomAddedToWidget({super.key, required this.id});

  @override
  State<CustomAddedToWidget> createState() => _CustomAddedToWidgetState();
}

class _CustomAddedToWidgetState extends State<CustomAddedToWidget> {
  // ✅ Form key যোগ করা হয়েছে
  final _formKey = GlobalKey<FormState>();

  final titileController = TextEditingController();
  final dateController = TextEditingController();
  final _descriptionController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();
  bool isDataLoaded = false;

  // ✅ Assign To validation এর জন্য
  String? assignToError;

  @override
  void dispose() {
    titileController.dispose();
    dateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    getFatchPersonRx.getFatchPerson(id: widget.id);
    super.initState();
  }

  final List<String> persons = ["Domini", "saima", "clara", "farzid"];
  String? person;

  // ✅ Dropdown validation method
  bool _validateDropdown() {
    if (person == null || person!.isEmpty) {
      setState(() {
        assignToError = "Please assign to someone";
      });
      return false;
    }
    setState(() {
      assignToError = null;
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      // ✅ Form widget দিয়ে wrap করা হয়েছে
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add To-Do",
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

              // ✅ Title validation
              CustomFormField(
                fillColor: AppColor.cFFFFFF,
                hintText: "Book travel insurance",
                controller: titileController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Title is required";
                  }
                  return null;
                },
              ),
              UIHelper.verticalSpace(20.h),

              Text(
                "Due Date",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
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
                      final formatted = DateFormat("yyyy-MM-dd").format(date);
                      setState(() {
                        dateController.text = formatted;
                      });
                      log("Picked End Date: $formatted");
                    },
                  );
                },
                child: AbsorbPointer(
                  child: CustomFormField(
                    fillColor: AppColor.cFFFFFF,
                    isRead: true,
                    textInputAction: TextInputAction.next,
                    controller: dateController,
                    hintText: "Start Date",
                    prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),

              Text(
                "Assign To *",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(8.h),

              // ✅ Assign To Dropdown + error message
              StreamBuilder(
                stream: getFatchPersonRx.getFatchPersonStream,
                builder: (context, snapShot) {
                  if (snapShot.connectionState == ConnectionState.waiting) {
                    return SizedBox.shrink();
                  } else if (snapShot.hasData) {
                    PersonResponse response = snapShot.data;

                    if (response.data == null || response.data!.isEmpty) {
                      return Text("No person found");
                    }
                    final List<String> fullNameList =
                        response.data
                            ?.map<String>((item) => item.fullName.toString())
                            .toList() ??
                        [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomDropdown(
                          selectedValue: person,
                          hintText: 'Select',
                          items: fullNameList,
                          onChanged: (value) {
                            setState(() {
                              person = value;
                              assignToError = null; // ✅ error clear

                              final selected = response.data!.firstWhere(
                                (item) => item.fullName == value,
                                orElse: () => response.data!.first,
                              );
                              getFatchPersonRx.asseignId = selected.userId;
                            });
                          },
                          isBorder: assignToError != null,
                          borderColor:
                              assignToError != null ? Colors.red : null,
                          backgroundColor: AppColor.cFFFFFF,
                          dropDownColor: AppColor.cFFFFFF,
                        ),
                        // ✅ Assign To error message
                        if (assignToError != null)
                          Padding(
                            padding: EdgeInsets.only(top: 4.h, left: 8.w),
                            child: Text(
                              assignToError!,
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                      ],
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
              UIHelper.verticalSpace(20.h),

              Text(
                "Notes",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(8.h),
              CustomFormField(
                fillColor: AppColor.cFFFFFF,
                controller: _descriptionController,
                hintText: "Note here",
                maxline: 3,
              ),
              UIHelper.verticalSpace(20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 20.h),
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
                    child: CustomDialogButtonWidget(
                      textStyle: TextFontStyle.headline14w400c3D4040sfPro
                          .copyWith(color: AppColor.cFFFFFF),
                      onTap: () {
                        // ✅ Form + Dropdown একসাথে validate
                        final isFormValid = _formKey.currentState!.validate();
                        final isDropdownValid = _validateDropdown();

                        if (isFormValid && isDropdownValid) {
                          log(
                            "Selected Person: ${getFatchPersonRx.asseignId ?? ""}",
                          );
                          addTodoRx
                              .addTodo(
                                title: titileController.text,
                                dueDate: dateController.text,
                                notes: _descriptionController.text,
                                asseignedId: getFatchPersonRx.asseignId ?? "",
                                id: widget.id,
                              )
                              .waitingForSucess()
                              .then((success) {
                                if (success) {
                                  ToastUtil.showLongToast("To do created");
                                  getTodosListRx.getTOdos(
                                    id: widget.id,
                                    status: "all",
                                  );
                                  getTodosListRx.getTOdos(
                                    id: widget.id,
                                    status: "mine",
                                  );
                                  getTodosListRx.getTOdos(
                                    id: widget.id,
                                    status: "complete",
                                  );
                                  NavigationService.goBack;
                                }
                              });
                        }
                      },
                      name: 'Create To-Do',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
