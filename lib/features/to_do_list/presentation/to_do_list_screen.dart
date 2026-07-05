import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/to_do_list/presentation/widget/custom_to_list_tile_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/model/get_expense_list_response.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/travel_expense_screen.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ToDoListScreen extends StatefulWidget {
  const ToDoListScreen({super.key});

  @override
  State<ToDoListScreen> createState() => _ToDoListScreenState();
}

class _ToDoListScreenState extends State<ToDoListScreen> {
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
          "To-Do List",
          style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
            color: AppColor.c2C3E50,
          ),
        ),
      ),
      body: Padding(
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            StreamBuilder(
              stream: getExpenseRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapShot.hasData) {
                  GetExpenseListResponse response = snapShot.data;

                  if (response.data == null || response.data!.isEmpty) {
                    return CustomEmptyScreenWidget(
                      title: "No To-Do's",
                      subTitle: "Create a trip to start adding your To-Do's",
                      icon: Assets.icons.toDoBoldIcon,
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
                      response.data
                          ?.where((e) => e.status == "past")
                          .toList() ??
                      [];

                  return Expanded(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (currentTrips.isNotEmpty) ...[
                            Text(
                              "Current Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                            UIHelper.verticalSpaceMedium,
                            buildTripList(currentTrips),
                            //   UIHelper.verticalSpaceMediumLarge,
                          ],
                          if (upcomingTrips.isNotEmpty) ...[
                            Text(
                              "Upcoming Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                            UIHelper.verticalSpaceMedium,
                            buildTripList(upcomingTrips),
                            //  UIHelper.verticalSpaceMediumLarge,
                          ],
                          if (pastTrips.isNotEmpty) ...[
                            Text(
                              "Past Trips",
                              style: TextFontStyle.headline20w600c1A1A1AsfPro,
                            ),
                            UIHelper.verticalSpaceMedium,
                            buildTripList(pastTrips),
                            UIHelper.verticalSpaceMediumLarge,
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
      ),
    );
  }

  Widget buildTripList(List<Datum> trips) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final trip = trips[index];
        String travelers =
            trip.members
                ?.map((member) => member.fullName ?? "")
                .where((name) => name.isNotEmpty)
                .join(", ") ??
            "No travelers";
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Dismissible(
            key: ValueKey(trip),
            onDismissed: (DismissDirection direction) {
              deleleteTripRx
                  .deleteTrip(id: trip.id ?? 0)
                  .waitingForSucess()
                  .then((success) {
                    if (success) {
                      ToastUtil.showLongToast("Remove Trip");
                      getExpenseRx.getExpense();
                    }
                  });
            },
            child: CustomToDoListTileWidget(
              tripTitle: trip.tripName ?? "",
              dateRange: trip.dateRange ?? "",
              travelers: travelers,
              progressText: trip.display ?? "",
              iconPath: Assets.icons.doneIcon2,
              isCompleted: true,
              onTap: () {
                NavigationService.navigateToWithArgs(Routes.addToListScreen, {
                  'id': trip.id ?? "",
                  'tile': trip.tripName ?? "",
                });
              },
            ),
          ),
        );
      },
    );
  }
}
