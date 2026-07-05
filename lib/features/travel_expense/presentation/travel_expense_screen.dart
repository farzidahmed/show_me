import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_travel_expenseTile_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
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
                  return CustomEmptyScreenWidget(
                    title: "No Expenses",
                    subTitle: "Create your first trip to add your expenses",
                    icon: Assets.icons.expensiveBoldIcon,
                  );
                }
                final currentTrips =
                    response.data
                        ?.where((e) => e.status == "current")
                        .toList() ??
                    [];
                final upcomingTrips =
                    response.data
                        ?.where((e) => e.status == "upcoming")
                        .toList() ??
                    [];
                final pastTrips =
                    response.data?.where((e) => e.status == "past").toList() ??
                    [];

                return Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (currentTrips.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              "Current Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                          ),
                          UIHelper.verticalSpaceMedium,
                          buildTripList(currentTrips),
                          //  UIHelper.verticalSpaceMediumLarge,
                        ],
                        if (upcomingTrips.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              "Upcoming Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                          ),
                          UIHelper.verticalSpaceMedium,
                          buildTripList(upcomingTrips),
                          // UIHelper.verticalSpaceMediumLarge,
                        ],
                        if (pastTrips.isNotEmpty) ...[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              "Past Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                          ),
                          UIHelper.verticalSpaceMedium,
                          buildTripList(pastTrips),
                          // UIHelper.verticalSpaceMediumLarge,
                        ],
                      ],
                    ),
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

  Widget buildTripList(List<Datum> trips) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final data = trips[index];
        String formatDate(String? dateString) {
          if (dateString == null || dateString.isEmpty) {
            return "";
          }

          try {
            DateTime date = DateTime.parse(dateString);
            return DateFormat('MMM dd, yyyy').format(date); // Jul 15, 2025
          } catch (e) {
            return dateString; // Parse na hole original string return korbe
          }
        }

        String travelers =
            data.members
                ?.map((member) => member.fullName ?? "")
                .where((name) => name.isNotEmpty)
                .join(", ") ??
            "No travelers";
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: CustomTravelExpenseTIleWidget(
            title: data.tripName ?? "",
            dateRange:
                "${formatDate(data.startDate?.toString())} - ${formatDate(data.endDate?.toString())}",
            participants: travelers,
            peopleIconPath: Assets.icons.peopleIcon,
            editIconPath: Assets.icons.editIcon4,
            onEdit: () {
              log("Edit tapped!");
            },
            onTap: () {
              NavigationService.navigateToWithArgs(
                Routes.travelExpenseListScreen,
                {"id": data.id ?? "", "appBarTitle": data.tripName ?? ""},
              );
            },
          ),
        );
      },
    );
  }
}

class CustomEmptyScreenWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final String icon;
  final double? topHeight;
  const CustomEmptyScreenWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.icon,
    this.topHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: topHeight ?? 230.r),
      child: Center(
        child: Column(
          spacing: 8.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image.asset(
            //   Assets.images.ex.path,
            //   width: 64.w,
            //   height: 64.h,
            // ),
            // DESIGN DOC FIX — Issues #12 & #15:
            // The empty-state icon was rendered at 64.w in both the Expenses screen
            // (Issue #12) and the To-Do screen (Issue #15).
            // The design spec mandates Empty State icons = Regular, 56 pt.
            // Corrected to 56.w here — this widget is shared by both screens,
            // so the fix applies globally to all empty-state usages.
            SvgPicture.asset(icon, width: 56.w),

            Text(
              title,
              style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColor.c2C3E50,
              ),
            ),
            // Text(
            //   description,
            //   style: TextFontStyle
            //       .headline16w400c52595FsfPro
            //       .copyWith(color: AppColor.cA0A4B8),
            //   textAlign: TextAlign.center,
            // ),
            Padding(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              padding: EdgeInsets.symmetric(horizontal: 48.w),
              child: Text(
                textAlign: TextAlign.center,
                subTitle,
                style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                  color: AppColor.c2C3E50,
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
            // DESIGN DOC FIX — Issues #12 & #15 (secondary widget):
            // Same 64.w → 56.w fix applied here for consistency.
            SvgPicture.asset(icon, width: 56.w),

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
