import 'dart:developer';

import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/person_reponse.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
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

class CustomEditTodoWidget extends StatefulWidget {
  final int id;
  final int todosId;
  const CustomEditTodoWidget({
    super.key,
    required this.id,
    required this.todosId,
  });

  @override
  State<CustomEditTodoWidget> createState() => _CustomEditTodoWidgetState();
}

class _CustomEditTodoWidgetState extends State<CustomEditTodoWidget> {
  final titileController = TextEditingController();
  final dateController = TextEditingController();

  final _descriptionController = TextEditingController();
  final ValueNotifier<XFile?> imagePath = ValueNotifier<XFile?>(null);
  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    titileController.dispose();
    dateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  bool isDataLoaded = false;

  List<String> persons = ["Domini", "saima", "clara", "farzid"];

  String? person;
  @override
  void initState() {
    getFatchPersonRx.getFatchPerson(id: widget.id);
    super.initState();
  }

  final DateFormat formatter = DateFormat('dd MMMM, yyyy');
  @override
  Widget build(BuildContext context) {
    log("todo id>>>>${widget.id}");
    return StreamBuilder(
      stream: getTodosListRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        } else if (snapShot.hasData) {
          TodosResponse response = snapShot.data;
          final todoItem = response.data?.firstWhere(
            (element) => element.id == widget.id,
            orElse: () => response.data!.first,
          );
          if (!isDataLoaded) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {
                titileController.text = todoItem?.title ?? "";
                // dateController.text = todoItem?.dueDate ?? "";
                _descriptionController.text = todoItem?.notes ?? "";
                person = todoItem?.assignedToUsername;
                // if (todoItem?.dueDate != null &&
                //     todoItem!.dueDate!.isNotEmpty) {
                //   try {
                //     // API যে format এ দেয় সেটা parse করো
                //     final parsedDate = DateFormat(
                //       'dd MMMM, yyyy',
                //     ).parse(todoItem.dueDate!.trim());
                //     dateController.text = DateFormat(
                //       'yyyy-MM-dd',
                //     ).format(parsedDate);
                //     selectedDate = parsedDate;
                //   } catch (e) {
                //     // যদি already yyyy-MM-dd format এ থাকে
                //     dateController.text = todoItem.dueDate ?? "";
                //   }
                // }
                log("dueDate >>>> ${todoItem?.dueDate}");
                log("dueDate >>>> ${todoItem?.dueDate}");
                dateController.text =
                    todoItem?.dueDate != null
                        ? DateFormat('yyyy-MM-dd').format(
                          DateFormat('dd MMMM, yyyy').parse(todoItem!.dueDate!),
                        )
                        : "";
                isDataLoaded = true;
              });
            });
          }

          return SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    "Title *",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    fillColor: AppColor.cFFFFFF,
                    hintText: "Book travel insurance",
                    controller: titileController,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Due Date",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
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
                          dateController.text = formatted;

                          log("Picked End Date: $formatted");
                        },
                      );
                    },
                    child: AbsorbPointer(
                      child: CustomFormField(
                        hintTextStyle: TextFontStyle.headline16w300cA0A4B8sfPro
                            .copyWith(fontSize: 12.sp),
                        style: TextFontStyle.headline14w400c52595FsfPro
                            .copyWith(
                              fontSize: 12.sp,
                              overflow: TextOverflow.ellipsis,
                            ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          vertical: 16.h,
                        ),
                        fillColor: AppColor.cFFFFFF,
                        isRead: true,
                        textInputAction: TextInputAction.next,
                        controller: dateController,
                        hintText: "Due Date",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Start date is required";
                          }
                          return null;
                        },
                        prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
                      ),
                    ),
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Assign To *",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpaceSmall,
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
                                ?.map<String>(
                                  (item) => item.fullName.toString(),
                                )
                                .toList() ??
                            [];
                        return CustomDropdown(
                          selectedValue: person,
                          hintText: 'Select',
                          items: fullNameList,
                          onChanged: (value) {
                            setState(() {
                              person = value;
                            });
                          },
                          isBorder: false,
                          backgroundColor: AppColor.cFFFFFF,
                          dropDownColor: AppColor.cFFFFFF,
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),

                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  Text(
                    "Notes",
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  UIHelper.verticalSpaceSmall,
                  CustomFormField(
                    fillColor: AppColor.cFFFFFF,
                    controller: _descriptionController,
                    hintText: "Add Notes",
                    maxline: 3,
                  ),
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  UIHelper.verticalSpaceMedium,
                  CustomAddButtonWIdget(
                    buttonName: "Save Changes",
                    onTap: () {
                      editTodosRx
                          .editTodos(
                            title: titileController.text,
                            dueDdate: dateController.text,
                            assignedTo: person ?? "",
                            notes: _descriptionController.text,
                            id: widget.todosId,
                          )
                          .waitingForSucess()
                          .then((sucess) {
                            if (sucess) {
                              NavigationService.goBack;
                              ToastUtil.showLongToast("To-Dos updated");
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
                            }
                          });

                      log(
                        "getFatchPersonRx.asseignId >>>> ${getFatchPersonRx.asseignId}",
                      );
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
