import 'package:claradonaldson_app/common/custom_form_field.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/model/get_trip_response.dart';
import 'package:claradonaldson_app/features/home/model/search_trip_response.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_destination_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_home_headling_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_trip_card_widget.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/home_emty_message.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    getTripRx.getTrip(status: "current");
    getTripRx.getTrip(status: "upcoming");

    // Currentd

    // Past
    getTripRx.getTrip(status: "past");

    super.initState();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
    });

    if (query.isNotEmpty) {
      getSearchTripRx.searchTrip(searchQuery: query);
    }
  }

  // ---------------- FORMAT DATE ----------------
  String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return "";

    try {
      DateTime date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  bool _isSearching = false;
  bool _hasTripData = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Show Me", style: TextFontStyle.headline28w600c2C3E50sfPro),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(4.h),

              // ---------- HEADER ----------
              // Center(
              //   child: Text(
              //     "ShowMe",
              //     style: TextFontStyle.headline28w600c2C3E50sfPro,
              //   ),
              // ),
              // UIHelper.verticalSpace(20.h),
              StreamBuilder(
                stream: getProfileRx.getProfileStream,
                builder: (context, snapShot) {
                  if (snapShot.connectionState == ConnectionState.waiting) {
                    return SizedBox.shrink();
                  } else if (snapShot.hasData) {
                    ProfileResponse response = snapShot.data;
                    return CustomHomeHeadlingWidget(
                      profileData: response.data!,
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),

              UIHelper.verticalSpace(16.h),

              // ---------- SEARCH ----------
              CustomFormField(
                prefixIcon: Padding(
                  padding: EdgeInsets.all(2.sp),
                  child: SvgPicture.asset(Assets.icons.searchIcon),
                ),
                hintText: "Search trips",
                fillColor: AppColor.cFFFFFF,
                borderRadius: 14.r,
                onChanged: _onSearchChanged,
              ),

              UIHelper.verticalSpace(20.h),

              // ---------- STREAM BUILDER ----------
              _isSearching
                  ? StreamBuilder(
                    stream: getSearchTripRx.getTripDetailsStream,
                    builder: (context, snapShot) {
                      if (snapShot.connectionState == ConnectionState.waiting) {
                        return SizedBox.shrink();
                      } else if (snapShot.hasData) {
                        SearchTripResponse response = snapShot.data;
                        if (response.data == null || response.data!.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 40.h),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 64.sp,
                                    color: AppColor.c6C757D.withOpacity(0.5),
                                  ),
                                  UIHelper.verticalSpace(16.h),
                                  Text(
                                    "No trip found",
                                    style: TextFontStyle
                                        .headline14w400c3D4040sfPro
                                        .copyWith(color: AppColor.c6C757D),
                                  ),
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
                            //  final trip = currentTrips[index];
                            final trip = response.data?[index];

                            return CustomTripCardWidget(
                              onTap: () {
                                NavigationService.navigateToWithArgs(
                                  Routes.tripDetailsScreen,
                                  {'id': trip?.id ?? 0},
                                );
                              },
                              title: trip?.tripName ?? "",
                              location: trip?.destination ?? "",
                              dateRange: trip?.dateRange ?? "",
                              imageUrl: trip?.image ?? "",
                              statusLabel: trip?.status ?? "",
                            );
                          },
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  )
                  : buildStramBuilderWidget(),
            ],
          ),
        ),
      ),

      // ---------------- FAB BUTTON ----------------
      floatingActionButton:
          _hasTripData
              ? GestureDetector(
                onTap: () async {
                  showLoadingDialog(context);
                  await Future.delayed(Duration(milliseconds: 500));
                  NavigationService.goBack;
                  showAddtripDialog(context: context);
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

  //>>>>>>>>>>>>>>> all method<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
  Widget buildStramBuilderWidget() {
    return StreamBuilder(
      stream: getTripRx.getTripStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        }

        if (!snapshot.hasData) {
          return SizedBox.shrink();
        }

        GetTripResponse response = snapshot.data;
        //   GetTripResponse response = snapshot.data;

        final hasData = response.data != null && response.data!.isNotEmpty;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_hasTripData != hasData) {
            setState(() {
              _hasTripData = hasData;
            });
          }
        });

        if (!hasData) {
          return HomeEmtyMessageWidget();
        }
        if (response.data == null || response.data!.isEmpty) {
          return HomeEmtyMessageWidget();
        }

        // Filter lists
        final upcomingTrips =
            response.data?.where((e) => e.status == "upcoming").toList() ?? [];
        final currentTrips =
            response.data?.where((e) => e.status == "current").toList() ?? [];
        final pastTrips =
            response.data?.where((e) => e.status == "past").toList() ?? [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ------------------- CURRENT -------------------
            if (currentTrips.isNotEmpty) ...[
              Text(
                "Current Trips",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
              UIHelper.verticalSpace(16.h),

              buildCurrentTrip(currentTrips),
              UIHelper.verticalSpace(24.h),
            ],
            // ------------------- UPCOMING -------------------
            if (upcomingTrips.isNotEmpty) ...[
              Text(
                "Upcoming Trips",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
              UIHelper.verticalSpace(12.h),

              buildUpcomingMethod(upcomingTrips),
              UIHelper.verticalSpace(32.h),
            ],

            // ------------------- PAST -------------------
            if (pastTrips.isNotEmpty) ...[
              Text(
                "Past Trips",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
              UIHelper.verticalSpace(16.h),

              buildPastTripMethod(pastTrips),
            ],
          ],
        );
      },
    );
  }

  Widget buildCurrentTrip(List<Datum> currentTrips) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: currentTrips.length,
      itemBuilder: (context, index) {
        final trip = currentTrips[index];

        return CustomTripCardWidget(
          onTap: () {
            NavigationService.navigateToWithArgs(Routes.tripDetailsScreen, {
              'id': trip.id,
            });
          },
          title: trip.tripName ?? "",
          location: trip.destination ?? "",
          dateRange:
              "${formatDate(trip.startDate.toString())} - ${formatDate(trip.endDate.toString())}",
          imageUrl: trip.image ?? "",
          statusLabel: trip.status ?? "",
        );
      },
    );
  }

  Widget buildUpcomingMethod(List<Datum> upcomingTrips) {
    return SizedBox(
      height: 325.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        itemCount: upcomingTrips.length,
        itemBuilder: (context, index) {
          final trip = upcomingTrips[index];

          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: CustomDestinationCard(
              title: trip.tripName ?? "",
              location: trip.destination ?? "",
              dateRange:
                  "${formatDate(trip.startDate.toString())} - ${formatDate(trip.endDate.toString())}",
              imageUrl: trip.image ?? "",
              statusLabel: trip.status ?? "",
              // participantImages:
              //     trip.members
              //         ?.where((m) => m.image != null && m.image!.isNotEmpty)
              //         .map((m) => m.image!)
              //         .toList() ??
              //     [],
              onTap: () {
                NavigationService.navigateToWithArgs(Routes.tripDetailsScreen, {
                  'id': trip.id,
                });
              },
            ),
          );
        },
      ),
    );
  }

  Widget buildPastTripMethod(List<Datum> pastTrips) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: pastTrips.length,
      itemBuilder: (context, index) {
        final trip = pastTrips[index];

        return CustomTripCardWidget(
          onTap: () {
            NavigationService.navigateToWithArgs(Routes.tripDetailsScreen, {
              'id': trip.id,
            });
          },
          title: trip.tripName ?? "",
          location: trip.destination ?? "",
          dateRange:
              "${formatDate(trip.startDate.toString())} - ${formatDate(trip.endDate.toString())}",
          imageUrl: trip.image ?? "",
          statusLabel: trip.status ?? "",
        );
      },
    );
  }
}
