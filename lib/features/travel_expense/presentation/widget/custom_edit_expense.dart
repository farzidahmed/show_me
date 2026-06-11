import 'dart:developer';

import 'package:claradonaldson_app/common/custom_drop_down_widget.dart';
import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_add_trip_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/model/currency_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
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

class CustomEditExpense extends StatefulWidget {
  final int tripId;
  final int expenseId;
  const CustomEditExpense({
    super.key,
    required this.tripId,
    required this.expenseId,
  });

  @override
  State<CustomEditExpense> createState() => _CustomEditExpenseState();
}

class _CustomEditExpenseState extends State<CustomEditExpense> {
  final titile = TextEditingController();
  final _startDateController = TextEditingController();
  final _expenseController = TextEditingController();
  final _descriptionController = TextEditingController();

  final List<String> currencys = ["USD", "BDT"];

  String? currency;
  String? selectedPersonId;
  MemberListResponse? memberResponse;

  List<bool> selected = [];
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    getMemberListRx.getMember(id: widget.tripId);
  }

  List<String> get selectedSplitList {
    List<String> result = [];
    if (memberResponse?.data != null) {
      for (int i = 0; i < memberResponse!.data!.length; i++) {
        if (i < selected.length && selected[i]) {
          result.add(memberResponse!.data![i].userId ?? "");
        }
      }
    }
    return result;
  }

  bool isDataLoaded = false;

  @override
  void dispose() {
    _startDateController.dispose();
    titile.dispose();
    _expenseController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("trip id>>>>>>>${widget.tripId}");
    log("expense id>>>>>>>${widget.expenseId}");
    return StreamBuilder(
      stream: expenseRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapShot.hasData) {
          ExpenseResponse response = snapShot.data;

          Expense? targetExpense;
          for (var dateGroup in response.data ?? []) {
            for (var expense in dateGroup.expenses ?? []) {
              if (expense.id == widget.expenseId) {
                targetExpense = expense;
                break;
              }
            }
            if (targetExpense != null) break;
          }

          if (targetExpense == null) {
            return Center(child: Text("Expense not found"));
          }

          if (!isDataLoaded) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              setState(() {
                titile.text = targetExpense!.title ?? "";
                _expenseController.text = targetExpense.amount ?? "";
                currency = targetExpense.currency ?? "";
                _startDateController.text =
                    targetExpense.date != null
                        ? DateFormat('yyyy-MM-dd').format(targetExpense.date!)
                        : "";
                selectedPersonId = targetExpense.paidBy ?? "";
                _descriptionController.text = targetExpense.description ?? "";

                if (memberResponse?.data != null) {
                  if (targetExpense.splits != null &&
                      targetExpense.splits!.isNotEmpty) {
                    // ✅ API থেকে splits আসলে সেটা দিয়ে set করুন
                    List<String> splitUserIds =
                        targetExpense.splits!
                            .map((split) => split.user ?? "")
                            .toList();

                    selected = List.generate(
                      memberResponse!.data!.length,
                      (index) => splitUserIds.contains(
                        memberResponse!.data![index].userId,
                      ),
                    );
                  } else {
                    // ✅ splits না থাকলে সবাই default checked
                    selected = List.generate(
                      memberResponse!.data!.length,
                      (_) => true,
                    );
                  }
                }

                isDataLoaded = true;
              });
            });
          }

          return SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMediumLarge,
                Text(
                  "Title*",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                CustomFormField(
                  hintText: "Summer in Paris",
                  controller: titile,
                  fillColor: AppColor.cFFFFFF,
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Expenses*",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        shwoSeletedDialog(context: context);
                      },
                      child: SvgPicture.asset(
                        Assets.icons.infoIcons,
                        width: 16.w,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceSmall,
                Row(
                  spacing: 12.w,
                  children: [
                    Expanded(
                      child: CustomFormField(
                        controller: _expenseController,
                        inputType: TextInputType.number,
                        fieldHeight: 56.h,
                        hintText: "Amount",
                        fillColor: AppColor.cFFFFFF,
                      ),
                    ),
                    StreamBuilder(
                      stream: getCurrencyRx.getTripDetailsStream,
                      builder: (context, snapShot) {
                        if (snapShot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (snapShot.hasData) {
                          CurrencyResponse response = snapShot.data;
                          List<String> currencyCodes =
                              response.data!.map((e) => e.code ?? "").toList();

                          return Expanded(
                            child: CustomDropdown(
                              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                              height: 48.h,
                              selectedValue:
                                  currencyCodes.contains(currency)
                                      ? currency
                                      : null,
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Date*",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
            GestureDetector(
              onTap: () async {
                DateTime minDate = DateTime(2000);
                DateTime maxDate = DateTime(2100);
                
                try {
                  if (!getTripDetailsRx.dataFetcher.hasValue || getTripDetailsRx.dataFetcher.value.data?.id != widget.tripId) {
                    await getTripDetailsRx.getTripDetails(id: widget.tripId);
                  }

                  final tripData = getTripDetailsRx.dataFetcher.value.data;
                  if (tripData != null) {
                    if (tripData.startDate != null) {
                      minDate = tripData.startDate!;
                    }
                    if (tripData.endDate != null) {
                      maxDate = tripData.endDate!;
                    }
                  }
                } catch (e) {
                  log("Error fetching trip dates: $e");
                }
                
                if (selectedDate.isBefore(minDate)) {
                  selectedDate = minDate;
                }
                if (selectedDate.isAfter(maxDate)) {
                  selectedDate = maxDate;
                }

                showAppleStyleDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  minimumDate: minDate,
                  maximumDate: maxDate,
                  onDatePicked: (date) {
                    setState(() {
                      selectedDate = date;
                      _startDateController.text = formatDateYear(
                        selectedDate,
                      );
                    });
                    log("Picked Date: ${formatDateYear(date)}");
                  },
                );
              },
              child: AbsorbPointer(
                child: CustomFormField(
                  fillColor: AppColor.cFFFFFF,
                  controller: _startDateController,
                  hintText: "Select Date",
                  prefixIcon: SvgPicture.asset(Assets.icons.dateIcon),
                ),
              ),
            ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Text(
                  "Paid By*",
                  style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                    color: AppColor.c1A1A1A,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                StreamBuilder(
                  stream: getMemberListRx.getBookingStream,
                  builder: (context, memberSnapshot) {
                    if (memberSnapshot.hasData) {
                      memberResponse = memberSnapshot.data;

                      return CustomDropdown(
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
                                .toList() ??
                            [],
                        onChanged: (value) {
                          setState(() {
                            selectedPersonId = value;
                          });
                        },
                        isBorder: false,
                        backgroundColor: AppColor.cFFFFFF,
                        dropDownColor: AppColor.cFFFFFF,
                      );
                    }
                    return CustomDropdown(
                      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                      height: 48.h,
                      selectedValue: null,
                      hintText: 'Loading...',
                      items: [],
                      onChanged: (_) {},
                      isBorder: false,
                      backgroundColor: AppColor.cFFFFFF,
                      dropDownColor: AppColor.cFFFFFF,
                    );
                  },
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMedium,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Split By*",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (memberResponse?.data != null) {
                            bool allSelected = selected.every((item) => item);
                            selected = List.generate(
                              memberResponse!.data!.length,
                              (_) => !allSelected,
                            );
                          }
                        });
                      },
                      child: Text(
                        "Select All",
                        style: TextFontStyle.headline14w400c52595FsfPro
                            .copyWith(color: AppColor.c2C57AA),
                      ),
                    ),
                  ],
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceSmall,
                StreamBuilder(
                  stream: getMemberListRx.getBookingStream,
                  builder: (context, memberSnapshot) {
                    if (memberSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return SizedBox.shrink();
                    } else if (memberSnapshot.hasData) {
                      memberResponse = memberSnapshot.data;

                      // ✅ size adjust এ সবাই default true (checked)
                      if (selected.length != memberResponse!.data!.length) {
                        selected = List.generate(
                          memberResponse!.data!.length,
                          (_) => true,
                        );
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: memberResponse!.data?.length ?? 0,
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
                  controller: _descriptionController,
                  maxline: 3,
                  fieldHeight: 56.h,
                  hintText: "Add notes about your trip...",
                  fillColor: AppColor.cFFFFFF,
                ),
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                UIHelper.verticalSpaceMediumLarge,
                CustomAddButtonWIdget(
                  buttonName: 'Save Changes',
                  onTap: () {
                    editExpenseRx
                        .editExpense(
                          title: titile.text,
                          ammount: _expenseController.text,
                          currency: currency ?? "",
                          date: _startDateController.text,
                          paidBY: selectedPersonId ?? "",
                          description: _descriptionController.text,
                          splite: selectedSplitList,
                          tripId: widget.tripId,
                          expenseId: widget.expenseId,
                        )
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            expenseRx.expense(id: widget.tripId);
                            expenseBalanceRx.expenseBalance(id: widget.tripId);
                            reimburseBalanceRx.reimburseBalance(
                              id: widget.tripId,
                            );
                            NavigationService.goBack;
                            ToastUtil.showLongToast(
                              "Expense edited successfully",
                            );
                          }
                        });
                  },
                ),
              ],
            ),
          );
        } else {
          return Center(child: Text("No Data Found"));
        }
      },
    );
  }
}
