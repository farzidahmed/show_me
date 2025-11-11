import 'dart:developer';

import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class CustomEditTodoWidget extends StatefulWidget {
  const CustomEditTodoWidget({super.key});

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

  final List<String> persons = ["Domini", "saima", "clara", "farzid"];

  String? person;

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
                  "Edit To-Do",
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
              "Title",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              hintText: "Book travel insurance",
              controller: titileController,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Due Date (optional)",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              hintText: "Date",
              controller: dateController,
              suffixIcon: GestureDetector(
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
                      dateController.text = formatDate(selectedDate);
                      // "${picked.year}-${picked.month}-${picked.day}";
                    });
                    log("Date $selectedDate");
                  }
                },
                child: Icon(Icons.calendar_today_sharp),
              ),
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Assign To",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomDropdown(
              selectedValue: person,
              hintText: 'Select',
              items: persons,
              onChanged: (value) {
                setState(() {
                  person = value;
                });
              },
              isBorder: false,
              backgroundColor: AppColor.cFFFFFF,
              dropDownColor: AppColor.cFFFFFF,
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Notes (optional)",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              fillColor: AppColor.cFFFFFF,
              controller: _descriptionController,
              hintText: "Add notes about your trip...",
              maxline: 3,
            ),
            UIHelper.verticalSpace(20.h),
            Row(
              spacing: 14.w,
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
                // Expanded(
                //   child: CustomButton(onTap: () {}, btnName: 'Save Changes'),
                // ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 18.h,
                      horizontal: 20.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.c2C3E50,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Text(
                      "Save Changes",
                      style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                        color: AppColor.cFFFFFF,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
