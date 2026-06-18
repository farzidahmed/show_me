import 'dart:developer';

import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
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
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMediumLarge,

            Text(
              "Title *",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,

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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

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
            UIHelper.verticalSpaceSmall,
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
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              height: 48.h,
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

            Text(
              "Date *",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,

            // ✅ Date validation
            GestureDetector(
              onTap: () async {
                DateTime minDate = DateTime(2020);
                DateTime maxDate = DateTime(2030);
                DateTime initialDate = DateTime.now();

                try {
                  if (!getTripDetailsRx.dataFetcher.hasValue ||
                      getTripDetailsRx.dataFetcher.value.data?.id !=
                          widget.id) {
                    await getTripDetailsRx.getTripDetails(id: widget.id);
                  }

                  final tripData = getTripDetailsRx.dataFetcher.value.data;
                  if (tripData != null) {
                    if (tripData.startDate != null) {
                      minDate = tripData.startDate!;
                    }
                    if (tripData.endDate != null) {
                      maxDate = tripData.endDate!;
                    }

                    // Ensure initialDate is within bounds
                    if (initialDate.isBefore(minDate)) {
                      initialDate = minDate;
                    }
                    if (initialDate.isAfter(maxDate)) {
                      initialDate = maxDate;
                    }
                  }
                } catch (e) {
                  log("Error fetching trip dates: $e");
                }

                if (_startDateController.text.isNotEmpty) {
                  try {
                    DateTime parsed = DateTime.parse(_startDateController.text);
                    if (!parsed.isBefore(minDate) && !parsed.isAfter(maxDate)) {
                      initialDate = parsed;
                    }
                  } catch (e) {}
                }

                showAppleStyleDatePicker(
                  context: context,
                  initialDate: initialDate,
                  minimumDate: minDate,
                  maximumDate: maxDate,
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
                  hintTextStyle: TextFontStyle.headline16w300cA0A4B8sfPro
                      .copyWith(fontSize: 12.sp),
                  style: TextFontStyle.headline14w400c52595FsfPro.copyWith(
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

            Text(
              "Paid By *",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,

            // ✅ Paid By Dropdown + error
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomDropdown(
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  height: 48.h,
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSmall,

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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,

            Text(
              "Description",
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpaceSmall,
            CustomFormField(
              controller: descriptionController,
              maxline: 3,
              fieldHeight: 56.h,
              hintText: "Note here",
              fillColor: AppColor.cFFFFFF,
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMediumLarge,

            CustomAddButtonWIdget(
              buttonName: 'Create Expense',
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
                          reimburseBalanceRx.reimburseBalance(id: widget.id);
                          ToastUtil.showLongToast("Expense added successfully");
                        }
                      });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
