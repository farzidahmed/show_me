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
            "Title",
            style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
              color: AppColor.c1A1A1A,
            ),
          ),
          UIHelper.verticalSpace(8.h),
          CustomFormField(
            hintText: "Hotel,Restaurant..",
            controller: titleController,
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
              Expanded(
                child: CustomFormField(
                  inputType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  controller: amountController,
                  fieldHeight: 56.h,
                  hintText: "Amount",
                  fillColor: AppColor.cFFFFFF,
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
                      child: CustomDropdown(
                        height: 46.h,
                        selectedValue: currency,
                        hintText: 'Select',
                        items: currencyCodes,
                        onChanged: (value) {
                          setState(() {
                            currency = value;
                          });
                        },
                        isBorder: false,
                        backgroundColor: AppColor.cFFFFFF,
                        dropDownColor: AppColor.cFFFFFF,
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
          GestureDetector(
            onTap: () {
              showAppleStyleDatePicker(
                context: context,
                initialDate: DateTime.now(),
                minimumDate: DateTime(2020),
                maximumDate: DateTime(2030),
                onDatePicked: (date) {
                  final formatted = DateFormat("yyyy-MM-dd").format(date);

                  // ✅ show picked date in text field
                  _startDateController.text = formatted;

                  log("Picked End Date: $formatted");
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
                // validator: (value) {
                //   if (value == null || value.isEmpty) {
                //     return "Start date is required";
                //   }
                //   return null;
                // },
                prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
              ),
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
            selectedValue: selectedPersonId, // এখানে change
            hintText: 'Select',
            items:
                memberResponse?.data?.map((m) => m.userId ?? "").toList() ?? [],
            displayItems:
                memberResponse?.data?.map((m) => m.fullName ?? "").toList(),

            onChanged: (value) {
              setState(() {
                selectedPersonId = value;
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
                  if (memberResponse == null) return;

                  setState(() {
                    bool allSelected = selected.every((item) => item);

                    selected = List.generate(
                      memberResponse!.data!.length,
                      (_) => !allSelected,
                    );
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
                memberResponse = snapShot.data; // response টা save করুন

                // selected list এর size adjust করুন
                if (selected.length != memberResponse!.data!.length) {
                  selected = List.generate(
                    memberResponse!.data!.length,
                    (_) => false,
                  );
                }

                return ListView.builder(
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
                );
              } else {
                return SizedBox.shrink();
              }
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
            controller: descriptionController,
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
              Expanded(
                child: CustomButton(
                  onTap: () {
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

                            ToastUtil.showLongToast(
                              "Expense added successfully",
                            );
                          }
                        });
                  },
                  btnName: ' Expense',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
