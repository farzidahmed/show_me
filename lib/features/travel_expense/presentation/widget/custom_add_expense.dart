import 'dart:developer';

import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/travel_expense/model/currency_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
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
import 'package:intl/intl.dart';

class CustomAddExpense extends StatefulWidget {
  final int id;
  const CustomAddExpense({super.key, required this.id});

  @override
  State<CustomAddExpense> createState() => _CustomAddExpenseState();
}

class _CustomAddExpenseState extends State<CustomAddExpense> {
  // ✅ Form key যোগ করা হয়েছে
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  final _startDateController = TextEditingController();

  String? selectedPersonId;
  List<String> selectedMemberIds = [];
  MemberListResponse? memberResponse;

  final List<String> currencys = ["USD", "BDT"];

  String? currency;
  final List<String> persons = ["Saima", "Dominic", "clara", "farzid"];

  String? person;
  bool? value = false;
  final List<String> names = ["Clara", "John", "Emma", "Michael"];
  List<bool> selected = [];

  // ✅ Validation error গুলো track করার জন্য
  String? currencyError;
  String? paidByError;
  String? splitByError;

  @override
  void initState() {
    super.initState();
    getMemberListRx.getMember(id: widget.id);
    selected = List.generate(names.length, (_) => false);
  }

  List<String> get selectedSplitList {
    List<String> result = [];
    if (memberResponse?.data != null) {
      for (int i = 0; i < memberResponse!.data!.length; i++) {
        if (selected[i]) {
          result.add(memberResponse!.data![i].userId ?? "");
        }
      }
    }
    return result;
  }

  // ✅ Dropdown ও Split validation একসাথে চেক করার method
  bool _validateNonFormFields() {
    bool isValid = true;

    setState(() {
      // Currency validation
      if (currency == null || currency!.isEmpty) {
        currencyError = "Currency is required";
        isValid = false;
      } else {
        currencyError = null;
      }

      // Paid By validation
      if (selectedPersonId == null || selectedPersonId!.isEmpty) {
        paidByError = "Please select who paid";
        isValid = false;
      } else {
        paidByError = null;
      }

      // Split By validation — অন্তত একজন select করতে হবে
      if (!selected.contains(true)) {
        splitByError = "Please select at least one person";
        isValid = false;
      } else {
        splitByError = null;
      }
    });

    return isValid;
  }

  bool selectAll = false;
  DateTime selectedDate = DateTime.now();

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    _startDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      // ✅ Form widget দিয়ে wrap করা হয়েছে
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Add Expenses",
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
              hintText: "Hotel, Restaurant..",
              controller: titleController,
              fillColor: AppColor.cFFFFFF,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Title is required";
                }
                return null;
              },
            ),
            UIHelper.verticalSpace(20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Expense *",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showInfoDialog(context);
                  },
                  child: SvgPicture.asset(Assets.icons.infoIcons, width: 16.w),
                ),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            Row(
              spacing: 12.w,
              children: [
                // ✅ Amount validation
                Expanded(
                  child: CustomFormField(
                    inputType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    controller: amountController,
                    fieldHeight: 56.h,
                    hintText: "Amount",
                    fillColor: AppColor.cFFFFFF,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Amount is required";
                      }
                      if (double.tryParse(value) == null) {
                        return "Enter a valid amount";
                      }
                      return null;
                    },
                  ),
                ),
                StreamBuilder(
                  stream: getCurrencyRx.getTripDetailsStream,
                  builder: (context, snapShot) {
                    if (snapShot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapShot.hasData) {
                      CurrencyResponse response = snapShot.data;
                      List<String> currencyCodes =
                          response.data!.map((e) => e.code ?? "").toList();
                      return Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ✅ Currency Dropdown
                            CustomDropdown(
                              height: 46.h,
                              selectedValue: currency,
                              hintText: 'Select',
                              items: currencyCodes,
                              onChanged: (value) {
                                setState(() {
                                  currency = value;
                                  currencyError = null; // error clear
                                });
                              },
                              isBorder: currencyError != null,
                              borderColor:
                                  currencyError != null ? Colors.red : null,
                              backgroundColor: AppColor.cFFFFFF,
                              dropDownColor: AppColor.cFFFFFF,
                            ),
                            // ✅ Currency error message
                            if (currencyError != null)
                              Padding(
                                padding: EdgeInsets.only(top: 4.h, left: 8.w),
                                child: Text(
                                  currencyError!,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
            UIHelper.verticalSpace(20.h),

            Text(
              "Date *",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            // ✅ Date validation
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
                      _startDateController.text = formatted;
                    });
                    log("Picked Date: $formatted");
                  },
                );
              },
              child: AbsorbPointer(
                child: CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  isRead: true,
                  textInputAction: TextInputAction.next,
                  controller: _startDateController,
                  hintText: "Select Date",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Date is required";
                    }
                    return null;
                  },
                  prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
                ),
              ),
            ),
            UIHelper.verticalSpace(20.h),

            Text(
              "Paid By *",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            // ✅ Paid By Dropdown + error
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomDropdown(
                  height: 46.h,
                  selectedValue: selectedPersonId,
                  hintText: 'Select',
                  items:
                      memberResponse?.data
                          ?.map((m) => m.userId ?? "")
                          .toList() ??
                      [],
                  displayItems:
                      memberResponse?.data
                          ?.map((m) => m.fullName ?? "")
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPersonId = value;
                      paidByError = null; // error clear
                    });
                  },
                  isBorder: paidByError != null,
                  borderColor: paidByError != null ? Colors.red : null,
                  backgroundColor: AppColor.cFFFFFF,
                  dropDownColor: AppColor.cFFFFFF,
                ),
                if (paidByError != null)
                  Padding(
                    padding: EdgeInsets.only(top: 4.h, left: 8.w),
                    child: Text(
                      paidByError!,
                      style: TextStyle(color: Colors.red, fontSize: 12.sp),
                    ),
                  ),
              ],
            ),
            UIHelper.verticalSpace(20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Split By *",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (memberResponse == null) return;
                    setState(() {
                      bool allSelected = selected.every((item) => item);
                      selected = List.generate(
                        memberResponse!.data!.length,
                        (_) => !allSelected,
                      );
                      splitByError = null; // error clear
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

            StreamBuilder(
              stream: getMemberListRx.getBookingStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  memberResponse = snapShot.data;
                  if (selected.length != memberResponse!.data!.length) {
                    selected = List.generate(
                      memberResponse!.data!.length,
                      (_) => false,
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: memberResponse!.data?.length,
                        itemBuilder: (context, index) {
                          final member = memberResponse!.data![index];
                          return Row(
                            children: [
                              Checkbox(
                                value: selected[index],
                                onChanged: (bool? newValue) {
                                  setState(() {
                                    selected[index] = newValue ?? false;
                                    splitByError = null; // error clear
                                  });
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                              ),
                              Text(
                                member.fullName ?? "",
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
                      // ✅ Split By error message
                      if (splitByError != null)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h, left: 8.w),
                          child: Text(
                            splitByError!,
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
              "Description",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            CustomFormField(
              controller: descriptionController,
              maxline: 3,
              fieldHeight: 56.h,
              hintText: "Note here",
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
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      // ✅ Form + Dropdown + Split একসাথে validate
                      final isFormValid = _formKey.currentState!.validate();
                      final isExtraValid = _validateNonFormFields();

                      if (isFormValid && isExtraValid) {
                        addExpenseRx
                            .addExpense(
                              title: titleController.text,
                              ammount: amountController.text,
                              currency: currency ?? "",
                              date: _startDateController.text,
                              paidBY: selectedPersonId ?? "",
                              description: descriptionController.text,
                              id: widget.id,
                              splite: selectedSplitList,
                            )
                            .waitingForSucess()
                            .then((success) {
                              if (success) {
                                expenseRx.expense(id: widget.id);
                                NavigationService.goBack;
                                expenseBalanceRx.expenseBalance(id: widget.id);
                                reimburseBalanceRx.reimburseBalance(
                                  id: widget.id,
                                );
                                ToastUtil.showLongToast(
                                  "Expense added successfully",
                                );
                              }
                            });
                      }
                    },
                    btnName: 'Expense',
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
