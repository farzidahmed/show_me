import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ExpenseDetailsScreen extends StatelessWidget {
  final Expense? expense;
  final String? title;
  final String? amount;
  final String? paidBy;
  final String? date;
  final String? splitBy;
  final String? description;

  const ExpenseDetailsScreen({
    super.key,
    this.expense,
    this.title,
    this.amount,
    this.paidBy,
    this.date,
    this.splitBy,
    this.description,
  });

  String get _displayTitle => expense?.title ?? title ?? "";

  String get _displayAmount {
    if (expense != null) {
      final currency = expense?.currencyIcon ?? "";
      final amt = expense?.amount ?? "";
      return "$currency$amt";
    }
    return amount ?? "";
  }

  String get _displayPaidBy =>
      expense?.paidByName ?? expense?.paidBy ?? paidBy ?? "";

  String get _displayDate {
    if (expense?.date != null) {
      return DateFormat('yyyy-MM-dd').format(expense!.date!);
    }
    return date ?? "";
  }

  String get _displaySplitBy {
    if (expense?.splits != null && expense!.splits!.isNotEmpty) {
      final names = expense!.splits!
          .map((s) => (s.userName != null && s.userName!.isNotEmpty)
              ? s.userName!
              : (s.user ?? ''))
          .where((n) => n.isNotEmpty)
          .toList();
      if (names.isNotEmpty) {
        return names.join(', ');
      }
    }
    return splitBy ?? "";
  }

  String get _displayDescription => expense?.description ?? description ?? "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              child: SvgPicture.asset(
                Assets.icons.arrowLeft,
                width: 16.w,
              ),
            ),
            UIHelper.horizontalSpaceSmall,
            Text(
              "Expenses",
              style: TextFontStyle.headline20w600c1A1A1AsfPro,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Container(
          padding: EdgeInsets.all(16.sp),
          decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColor.cE2E5F0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection(
                title: "Title",
                value: _displayTitle,
              ),
              UIHelper.verticalSpaceMedium,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildSection(
                      title: "Expense",
                      value: _displayAmount,
                    ),
                  ),
                  Expanded(
                    child: _buildSection(
                      title: "Paid by",
                      value: _displayPaidBy,
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpaceMedium,
              _buildSection(
                title: "Date",
                value: _displayDate,
              ),
              UIHelper.verticalSpaceMedium,
              _buildSection(
                title: "Split by",
                value: _displaySplitBy,
              ),
              UIHelper.verticalSpaceMedium,
              _buildSection(
                title: "Description",
                value: _displayDescription,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextFontStyle.headline14w500c1A1A1AsfPro.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 15.sp,
            color: AppColor.c1A1A1A,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          value.isEmpty ? "N/A" : value,
          style: TextFontStyle.headline14w400c52595FsfPro.copyWith(
            color: AppColor.c3D4040,
            fontSize: 15.sp,
          ),
        ),
      ],
    );
  }
}
