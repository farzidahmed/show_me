import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/expense_balance_response.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBalanceWidget extends StatefulWidget {
  const CustomBalanceWidget({super.key});

  @override
  State<CustomBalanceWidget> createState() => _CustomBalanceWidgetState();
}

class _CustomBalanceWidgetState extends State<CustomBalanceWidget> {
  @override
  // void initState() {
  // expenseBalanceRx.expenseBalance(id: )
  //   super.initState();
  // }
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: expenseBalanceRx.getExpenseBalanceStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        } else if (snapShot.hasData) {
          ExpenseBalanceResponse response = snapShot.data;
          return Column(
            children: [
              // Text("Overall, you owe \$145.00")
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4.h,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Overall, you owe ",
                          style: TextFontStyle.headline16w600C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                          children: [
                            TextSpan(
                              text:
                                  "${response.currencyIcon ?? ""}${response.youOwe ?? ""}",
                              style: TextFontStyle.headline16w500C9A9A9AsfPro
                                  .copyWith(color: AppColor.cEF4444),
                            ),
                          ],
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          text: "And you are owed  ",
                          style: TextFontStyle.headline16w600C9A9A9AsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                          children: [
                            TextSpan(
                              text:
                                  "${response.currencyIcon ?? ""} ${response.youAreOwed}",
                              style: TextFontStyle.headline16w500C9A9A9AsfPro
                                  .copyWith(color: AppColor.c2ECC71),
                            ),
                          ],
                        ),
                      ),

                      // Icons( icons.info_outline, color: AppColor.cC4CDD5, size: 16.w),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      showInfoDialog(context);
                    },
                    child: Icon(
                      Icons.info_outline_rounded,
                      color: AppColor.c1A1A1A,
                      size: 32..w,
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(50.h),

              CustomBalanceRattingWidget(listData: response.detailed ?? []),
            ],
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}

class CustomBalanceRattingWidget extends StatelessWidget {
  final List<Detailed> listData;
  const CustomBalanceRattingWidget({super.key, required this.listData});

  @override
  Widget build(BuildContext context) {
    if (listData.isEmpty) {
      return Text(
        "No Balance Found",
        style: TextFontStyle.headline16w500C9A9A9AsfPro,
      );
    }

    /// 🔥 Find maximum amount for scaling
    final maxAmount = listData
        .map((e) => (double.tryParse(e.amount.toString()) ?? 0).abs())
        .reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 420.h, // total available chart height
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: listData.length,
        separatorBuilder: (_, __) => SizedBox(width: 20.w),
        itemBuilder: (_, index) {
          final user = listData[index];
          final amount = (double.tryParse(user.amount.toString()) ?? 0.0);

          return BalanceItem(
            name: user.userName ?? "",
            amount: (amount),
            imageUrl: user.avatar ?? "",
            maxAmount: maxAmount,
          );
        },
      ),
    );
  }
}

class BalanceItem extends StatelessWidget {
  final String name;
  final double amount;
  final String imageUrl;
  final double maxAmount;

  const BalanceItem({
    super.key,
    required this.name,
    required this.amount,
    required this.imageUrl,
    required this.maxAmount,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPositive = amount >= 0;

    /// 🔥 Max bar height inside chart
    final double maxBarHeight = 260.h;

    /// 🔥 Scale proportionally
    final double calculatedHeight =
        maxAmount == 0 ? 40.h : (amount.abs() / maxAmount) * maxBarHeight;

    /// 🔥 Keep safe min & max
    final double barHeight = calculatedHeight.clamp(40.h, maxBarHeight);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        /// BAR
        Container(
          height: barHeight,
          width: 70.w,
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100.r),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors:
                  isPositive
                      ? const [Color(0xFF176639), Color(0xFF2ECC71)]
                      : const [Color(0xFFFF5C5C), Color(0xFF993737)],
            ),
          ),
          child: Align(
            alignment:
                isPositive ? Alignment.bottomCenter : Alignment.topCenter,
            child: CustomNetworkImage(
              borderRadius: 100.r,
              height: 44.h,
              width: 44.w,
              urls: imageUrl,
            ),
          ),
        ),

        SizedBox(height: 10.h),

        /// NAME
        Text(
          name,
          style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
            color: AppColor.c6C7A7D,
          ),
        ),

        SizedBox(height: 10.h),

        /// AMOUNT
        Text(
          "${isPositive ? '+' : '-'} ${amount.abs().toStringAsFixed(0)}",
          style: TextFontStyle.headline14w500c52595FsfPro.copyWith(
            color: isPositive ? Colors.green : Colors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
