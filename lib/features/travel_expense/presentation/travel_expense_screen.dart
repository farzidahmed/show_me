import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_travel_expenseTile_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class TravelExpenseScreen extends StatefulWidget {
  const TravelExpenseScreen({super.key});

  @override
  State<TravelExpenseScreen> createState() => _TravelExpenseScreenState();
}

class _TravelExpenseScreenState extends State<TravelExpenseScreen> {
  @override
  void initState() {
    getExpenseRx.getExpense();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          "Travel Expenses",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StreamBuilder(
            stream: getExpenseRx.getTripDetailsStream,
            builder: (context, snapShot) {
              if (snapShot.connectionState == ConnectionState.waiting) {
                return Padding(
                  padding: EdgeInsets.only(top: 200.h),
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (snapShot.hasData) {
                GetExpenseListResponse response = snapShot.data;
                if (response.data == null || response.data!.isEmpty) {
                  // return Center(
                  //   child: Padding(
                  //     padding: EdgeInsets.only(top: 200.h),
                  //     child: SvgPicture.asset(Assets.icons.expensesSecond),
                  //   ),
                  // );
                  // //  CustonNoTextResponseWIdget(
                  // //   title: 'No Expenses',
                  // //   description: 'Create your first trip to add your expenses',
                  // //   icon: Assets.icons.expensesSecond,
                  // // );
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
                            style: TextFontStyle.headline24w600cA0A4B8sfPro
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
                            padding: EdgeInsets.symmetric(horizontal: 80.w),
                            child: Text(
                              textAlign: TextAlign.center,
                              "Create your first trip to add your expenses",
                              style: TextFontStyle.headline16w400c52595FsfPro
                                  .copyWith(color: AppColor.cA0A4B8),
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
                return Expanded(
                  child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemCount: response.data?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?[index];
                      String formatDate(String? dateString) {
                        if (dateString == null || dateString.isEmpty) {
                          return "";
                        }

                        try {
                          DateTime date = DateTime.parse(dateString);
                          return DateFormat(
                            'MMM dd, yyyy',
                          ).format(date); // Jul 15, 2025
                        } catch (e) {
                          return dateString; // Parse na hole original string return korbe
                        }
                      }

                      String travelers =
                          data?.members
                              ?.map((member) => member.fullName ?? "")
                              .where((name) => name.isNotEmpty)
                              .join(", ") ??
                          "No travelers";
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: CustomTravelExpenseTIleWidget(
                          title: data?.tripName ?? "",
                          dateRange:
                              "${formatDate(data?.startDate.toString() ?? "")} - ${formatDate(data?.endDate.toString())}",
                          participants: travelers,
                          peopleIconPath: Assets.icons.peopleIcon,
                          editIconPath: Assets.icons.editIcon4,
                          onEdit: () {
                            log("Edit tapped!");
                          },
                          onTap: () {
                            NavigationService.navigateToWithArgs(
                              Routes.travelExpenseListScreen,
                              {
                                "id": data?.id ?? "",
                                "appBarTitle": data?.tripName ?? "",
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}

class CustonNoTextResponseWIdget extends StatelessWidget {
  final String title;
  final String icon;
  final String description;
  const CustonNoTextResponseWIdget({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 200.r),
      child: Center(
        child: Column(
          spacing: 6.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon, width: 64.w),
            Text(
              title,
              style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              description,
              style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                color: AppColor.cA0A4B8,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
