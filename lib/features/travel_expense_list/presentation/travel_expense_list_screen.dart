import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse/presentation/reimburse_screen.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_balance_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_expense_tile_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_toggle_row_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TravelExpenseListScreen extends StatefulWidget {
  final int id;
  final String appBarTitle;
  const TravelExpenseListScreen({
    super.key,
    required this.id,
    required this.appBarTitle,
  });

  @override
  State<TravelExpenseListScreen> createState() =>
      _TravelExpenseListScreenState();
}

class _TravelExpenseListScreenState extends State<TravelExpenseListScreen> {
  int selectedIndex = 0;

  @override
  void initState() {
    expenseRx.expense(id: widget.id);
    getMemberListRx.getMember(id: widget.id);
    expenseBalanceRx.expenseBalance(id: widget.id);
    reimburseBalanceRx.reimburseBalance(id: widget.id);
    getCurrencyRx.getCurrency();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log("trip id>>>>>>>${widget.id}");
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            Expanded(
              child: Center(
                child: Text(
                  widget.appBarTitle,
                  style: TextFontStyle.headline20w600c1A1A1AsfPro,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(24.h),

            CustomToggleRow(
              options: ['Expenses', 'Balance', 'Reimburse'],
              selectedIndex: selectedIndex,
              onSelectionChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

            UIHelper.verticalSpace(28.h),
            selectedIndex == 0
                ? StreamBuilder(
                  stream: expenseRx.getTripDetailsStream,
                  builder: (context, snapShot) {
                    if (snapShot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapShot.hasData) {
                      ExpenseResponse response = snapShot.data;

                      if (response.data == null || response.data!.isEmpty) {
                        return Padding(
                          padding: EdgeInsetsGeometry.only(top: 200.r),
                          child: Center(
                            child: Column(
                              spacing: 6.h,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  Assets.images.ex.path,
                                  width: 64.w,
                                  height: 64.h,
                                ),
                                Text(
                                  "No Expenses",
                                  style: TextFontStyle
                                      .headline24w600cA0A4B8sfPro
                                      .copyWith(fontWeight: FontWeight.w500),
                                ),
                                // Text(
                                //   description,
                                //   style: TextFontStyle
                                //       .headline16w400c52595FsfPro
                                //       .copyWith(color: AppColor.cA0A4B8),
                                //   textAlign: TextAlign.center,
                                // ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 50.w,
                                  ),
                                  child: Center(
                                    child: Text(
                                      textAlign: TextAlign.center,
                                      "Create your first expense to start tracking trip spending",
                                      style: TextFontStyle
                                          .headline16w400c52595FsfPro
                                          .copyWith(color: AppColor.cA0A4B8),
                                    ),
                                  ),
                                ),
                                // CustonNoTextResponseWIdget(
                                //   title: 'No Expenses',
                                //   description:
                                //       'Create your first trip to add your expenses',
                                //   icon: Assets.icons.expensesSecond,
                                // ),
                              ],
                            ),
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: response.data?.length,
                        itemBuilder: (context, index) {
                          final date = response.data?[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIHelper.verticalSpace(16.h),
                              Text(
                                date?.date ?? "",
                                style: TextFontStyle.headline16w500C9A9A9AsfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),
                              UIHelper.verticalSpace(16.h),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: date?.expenses?.length,
                                itemBuilder: (context, index) {
                                  final expense = date?.expenses?[index];
                                  return Padding(
                                    padding: EdgeInsets.only(top: 12.h),
                                    child: CustomExpanse(
                                      title: expense?.title ?? "",
                                      amount:
                                          "${expense?.currencyIcon ?? ""} ${expense?.amount ?? ""}",
                                      subtitle: expense?.paidByName ?? "",
                                      iconPath: Assets.icons.planIcon,
                                      onTap: () {
                                        log("Card tapped");
                                      },
                                      onEdit: () {
                                        showEditExpense(
                                          context: context,
                                          tripId: widget.id,
                                          expenseId: expense?.id ?? 0,
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      );
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                )
                : selectedIndex == 1
                ? CustomBalanceWidget()
                : ReimburseScreen(),
          ],
        ),
      ),

      floatingActionButton:
          selectedIndex == 0
              ? GestureDetector(
                onTap: () {
                  //  showPickImageBottomSheet(context, imagePath);
                  showAddExpense(context: context, id: widget.id);
                },
                child: Container(
                  height: 48.h,
                  width: 48.w,
                  padding: EdgeInsets.all(10.sp),
                  decoration: BoxDecoration(
                    color: AppColor.c3C4D5E,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.add, size: 28.sp, color: AppColor.cFFFFFF),
                ),
              )
              : null,
    );
  }
}
