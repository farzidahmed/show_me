import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse/presentation/reimburse_screen.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_expense_tile_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_toggle_row_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TravelExpenseListScreen extends StatefulWidget {
  const TravelExpenseListScreen({super.key});

  @override
  State<TravelExpenseListScreen> createState() =>
      _TravelExpenseListScreenState();
}

class _TravelExpenseListScreenState extends State<TravelExpenseListScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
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
                  "Summer in Santorini ",
                  style: TextFontStyle.headline20w600c1A1A1AsfPro,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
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
                ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Monday, July 15",
                      style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),
                    CustomExpanse(
                      title: "Aegean Airlines Flight",
                      amount: "\$450.00",
                      subtitle: "Paid by You",
                      iconPath: Assets.icons.planIcon,
                      onTap: () {
                        log("Card tapped");
                      },
                      onEdit: () {
                        showEditExpense(context: context);
                      },
                    ),
                  ],
                )
                : ReimburseScreen(),
          ],
        ),
      ),

      floatingActionButton:
          selectedIndex == 0
              ? GestureDetector(
                onTap: () {
                  //  showPickImageBottomSheet(context, imagePath);
                  showAddExpense(context: context);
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
