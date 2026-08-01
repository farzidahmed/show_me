import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse/presentation/reimburse_screen.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/travel_expense_screen.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_balance_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_expense_tile_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_toggle_row_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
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
    getTripDetailsRx.getTripDetails(id: widget.id);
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
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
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
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpaceMediumLarge,

            CustomToggleRow(
              options: ['Expenses', 'Balance', 'Reimburse'],
              selectedIndex: selectedIndex,
              onSelectionChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceSmall,
            selectedIndex == 0
                ? StreamBuilder(
                  stream: expenseRx.getTripDetailsStream,
                  builder: (context, snapShot) {
                    if (snapShot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapShot.hasData) {
                      ExpenseResponse response = snapShot.data;

                      if (response.data == null || response.data!.isEmpty) {
                        return CustomEmptyScreenWidget(
                          topHeight: 141.h,
                          title: "No Expenses",
                          subTitle:
                              "Create your first expense to start tracking trip spending",
                          icon: Assets.icons.expensiveBoldIcon,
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
                              UIHelper.verticalSpaceMedium,
                              Text(
                                date?.date ?? "",
                                style: TextFontStyle.headline16w500C9A9A9AsfPro
                                    .copyWith(color: AppColor.c1A1A1A),
                              ),
                              // UIHelper.verticalSpaceMedium,
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: date?.expenses?.length,
                                itemBuilder: (context, index) {
                                  final expense = date?.expenses?[index];
                                  return Padding(
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    padding: EdgeInsets.only(top: 16.h),
                                    child: CustomExpanse(
                                      title: expense?.title ?? "",
                                      // DESIGN DOC FIX — Issue #14:
                                      // Currency formatting was inconsistent — a space was
                                      // being interpolated between the symbol and amount
                                      // (e.g. "€ 0.0" instead of "€0.0").
                                      // Per spec, currency symbol and value must be
                                      // concatenated directly with no whitespace separator.
                                      amount:
                                          "${expense?.currencyIcon ?? ""}${expense?.amount ?? ""}",
                                      subtitle:
                                          "Paid By ${expense?.paidByName ?? ""} ",
                                      iconPath: expense?.icon ?? "",
                                      onTap: () {
                                        if (expense != null) {
                                          NavigationService.navigateToWithArgs(
                                            Routes.expenseDetailsScreen,
                                            {'expense': expense},
                                          );
                                        }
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
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  padding: EdgeInsets.all(8.sp),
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
