import 'dart:developer';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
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

class CustomEditExpense extends StatefulWidget {
  const CustomEditExpense({super.key});

  @override
  State<CustomEditExpense> createState() => _CustomEditExpenseState();
}

class _CustomEditExpenseState extends State<CustomEditExpense> {
  final titile = TextEditingController();
  final _startDateController = TextEditingController();
  final List<String> currencys = ["Usd", "Bdt", "clara", "farzid"];

  String? currency;
  final List<String> persons = ["Saima", "Dominic", "clara", "farzid"];

  String? person;
  bool? value = false;
  final List<String> names = ["Clara", "John", "Emma", "Michael"];
  List<bool> selected = [];

  @override
  void initState() {
    super.initState();
    selected = List.generate(names.length, (_) => false);
  }

  bool selectAll = false;
  DateTime selectedDate = DateTime.now();
  @override
  void dispose() {
    _startDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Edit Expenses",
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
            hintText: "Summer in Paris",
            controller: titile,
            fillColor: AppColor.cFFFFFF,
          ),
          UIHelper.verticalSpace(20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Expense",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              GestureDetector(
                onTap: () {
                  log("Icons taped");
                  shwoSeletedDialog(context: context);
                },
                child: SvgPicture.asset(Assets.icons.infoIcons, width: 16.w),
              ),
            ],
          ),
          UIHelper.verticalSpace(8.h),
          Row(
            spacing: 12.w,
            children: [
              Expanded(
                child: CustomFormField(
                  fieldHeight: 56.h,
                  hintText: "Amount",
                  fillColor: AppColor.cFFFFFF,
                ),
              ),
              Expanded(
                child: CustomDropdown(
                  height: 46.h,
                  selectedValue: currency,
                  hintText: 'Select',
                  items: currencys,
                  onChanged: (value) {
                    setState(() {
                      currency = value;
                    });
                  },
                  isBorder: false,
                  backgroundColor: AppColor.cFFFFFF,
                  dropDownColor: AppColor.cFFFFFF,
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(20.h),
          Text(
            "Date",
            style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
              color: AppColor.c1A1A1A,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          // CustomFormField(
          //   fieldHeight: 56.h,
          //   hintText: "Date",
          //   fillColor: AppColor.cFFFFFF,
          //   prefixIcon: Icon(
          //     Icons.calendar_month_outlined,
          //     color: AppColor.cA0A4B8,
          //   ),
          // ),
          CustomFormField(
            fillColor: AppColor.cFFFFFF,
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
            "Paid By",
            style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
              color: AppColor.c1A1A1A,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          CustomDropdown(
            height: 46.h,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Split By",
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    bool allSelected = selected.every((item) => item);
                    selected = List.generate(names.length, (_) => !allSelected);
                  });
                },
                child: Text(
                  "Select All",
                  style: TextFontStyle.headline14w400c52595FsfPro.copyWith(
                    color: AppColor.c2C57AA,
                  ),
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(10.h),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            //  padding: EdgeInsets.all(16.w),
            itemCount: names.length,
            itemBuilder: (context, index) {
              return Row(
                children: [
                  Checkbox(
                    value: selected[index],
                    onChanged: (bool? newValue) {
                      setState(() {
                        selected[index] = newValue ?? false;
                      });
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  Text(
                    names[index],
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                ],
              );
            },
          ),
          UIHelper.verticalSpace(20.h),
          Text(
            "Description (optional)",
            style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
              color: AppColor.c1A1A1A,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          CustomFormField(
            maxline: 3,
            fieldHeight: 56.h,
            hintText: "Add notes about your trip...",
            fillColor: AppColor.cFFFFFF,
          ),
          UIHelper.verticalSpace(28.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 30.h),
              Expanded(
                child: GestureDetector(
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
              ),
              Expanded(child: CustomButton(onTap: () {}, btnName: 'Save')),
            ],
          ),
        ],
      ),
    );
  }
}
