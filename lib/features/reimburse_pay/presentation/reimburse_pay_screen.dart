import 'dart:developer';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse_pay/model/expense_details_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ReimbursePayScreen extends StatefulWidget {
  final String tripId;
  const ReimbursePayScreen({super.key, required this.tripId});

  @override
  State<ReimbursePayScreen> createState() => _ReimbursePayScreenState();
}

class _ReimbursePayScreenState extends State<ReimbursePayScreen> {
  @override
  void initState() {
    expenseDetailsRx.expenseDetails(expenseId: widget.tripId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log("expense id ${widget.tripId}");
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
              child: Text(
                "Reimburse",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: StreamBuilder(
          stream: expenseDetailsRx.getExpenseDetailsStream,
          builder: (context, snapShot) {
            if (snapShot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapShot.hasData) {
              ExpenseDetailsResponse response = snapShot.data;
              return Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.c2C3E50,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 24.w,
                      children: [
                        CustomNetworkImage(
                          height: 32.h,
                          width: 32.h,
                          borderRadius: 100.r,
                          urls:
                              response.data?.reimbursements?.fromUserAvatar ??
                              ""
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc9APxkj0xClmrU3PpMZglHQkx446nQPG6lA&s",
                        ),
                        // Positioned(
                        //   left: 16.w,
                        //   child: CustomNetworkImage(
                        //     height: 32.h,
                        //     width: 32.h,
                        //     borderRadius: 100.r,
                        //     urls:
                        //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc9APxkj0xClmrU3PpMZglHQkx446nQPG6lA&s",
                        //   ),
                        // ),
                        Expanded(
                          child: Text(
                            "You owe ${response.data?.reimbursements?.toUserName}",
                            style: TextFontStyle.headline16w400c52595FsfPro
                                .copyWith(color: Color(0xFFFFFFFF)),
                          ),
                        ),
                        Text(
                          " ${response.data?.reimbursements?.amount}",
                          style: TextFontStyle.headline16w400c52595FsfPro
                              .copyWith(color: Color(0xFFFFFFFF)),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(36.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 12.h,
                      horizontal: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: AppColor.cE2E5F0),
                    ),
                    child: Row(
                      spacing: 12.w,
                      children: [
                        SvgPicture.asset(Assets.icons.okIcon, width: 28.w),
                        Text(
                          "Mark as already paid",
                          style: TextFontStyle.headline16w400c52595FsfPro
                              .copyWith(color: AppColor.c1A1A1A),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(36.h),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.cFFFFFF,
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(color: AppColor.cE2E5F0),
                      ),
                      child: Row(
                        spacing: 12.w,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(Assets.icons.applePay, width: 28.w),
                          Expanded(
                            child: Text(
                              "Pay",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),
                          ),
                          SvgPicture.asset(
                            Assets.icons.arrowRightIcons,
                            width: 20.w,
                          ),
                        ],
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
      ),
    );
  }
}
