import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/home/presentation/widget/custom_booking_date_widget.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/member_list_response.dart';
import 'package:claradonaldson_app/features/trip_details/model/trip_details_response.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_booking_card_tile_widget.dart';
import 'package:claradonaldson_app/features/trip_details/presentation/widget/custom_trip_details_head_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class TripDetailsScreen extends StatefulWidget {
  final int id;
  const TripDetailsScreen({super.key, required this.id});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  List<String> participantImages = [
    'https://randomuser.me/api/portraits/women/44.jpg',
    'https://randomuser.me/api/portraits/men/32.jpg',
    'https://randomuser.me/api/portraits/women/68.jpg',
  ];
  List<Map<String, String>> dates = List.generate(10, (index) {
    return {
      'day': ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][index % 7],
      'date': (10 + index).toString(),
    };
  });
  int isSelectedDate = 0;

  @override
  void initState() {
    getTripDetailsRx.getTripDetails(id: widget.id);
    getBookingRx.getBooking(id: widget.id);
    getMemberListRx.getMember(id: widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cF9FAFB,
      appBar: AppBar(
        backgroundColor: AppColor.cF9FAFB,
        automaticallyImplyLeading: false,
        title: CustomAppBarWidget(titile: 'Trip Details'),
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
              stream: getTripDetailsRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: CustomTripDetailsHeadWidget(
                      img:
                          "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                      tile: "Loading...",
                      onTap: () {},
                    ),
                  );
                } else if (snapShot.hasData) {
                  TripDetailsResponse tripDetails = snapShot.data;
                  return CustomTripDetailsHeadWidget(
                    img: tripDetails.data?.image ?? "",
                    //   "https://gp-aroya-cruise.oss-me-central-1.aliyuncs.com/destinations/santorini/_992x449_crop_center-center_82_line/Santorini-photo-01.jpg",
                    tile: tripDetails.data?.tripName ?? "",
                    onTap: () {
                      showEditTripDialog(
                        context: context,
                        id: tripDetails.data?.id ?? 0,
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(16.h),

            Container(
              padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColor.cFFFFFF,
                borderRadius: BorderRadius.circular(14.h),
                border: Border(
                  top: BorderSide(color: AppColor.cEEF1F5, width: 1.0),
                  bottom: BorderSide(color: AppColor.cEEF1F5, width: 1.0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Trip Members",
                    style: TextFontStyle.headline18w500c1A1A1AsfPro,
                  ),
                  UIHelper.verticalSpace(12.h),
                  StreamBuilder(
                    stream: getMemberListRx.getBookingStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasData) {
                        // FIXED: MemberListResponse থেকে data list বের করুন
                        final MemberListResponse response = snapshot.data;
                        final members =
                            response.data ?? []; // এখানে actual list পাবেন

                        // Filter করুন যাদের image আছে
                        final participantImages =
                            members
                                .where(
                                  (member) =>
                                      member.image != null &&
                                      member.image!.isNotEmpty,
                                )
                                .map((member) => member.image!)
                                .toList();

                        // Names extract করুন
                        final participantNames =
                            members
                                .map((member) {
                                  if (member.permission == "owner") {
                                    return "You";
                                  }
                                  return member.fullName ?? "";
                                })
                                .where((name) => name.isNotEmpty)
                                .toList();

                        // Names কে comma separated string এ convert করুন
                        final namesText = participantNames.join(", ");

                        return Column(
                          children: [
                            Row(
                              spacing: 8.w,
                              children: [
                                // Stacked circular avatars
                                if (participantImages.isNotEmpty)
                                  SizedBox(
                                    width: (participantImages.length * 24).w,
                                    height: 32.h,
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: List.generate(
                                        participantImages.length > 5
                                            ? 5
                                            : participantImages
                                                .length, // Max 5 images
                                        (index) {
                                          return Positioned(
                                            left: index * 24.w,
                                            child: CircleAvatar(
                                              radius: 16.r,
                                              backgroundImage: NetworkImage(
                                                participantImages[index],
                                              ),
                                              backgroundColor: Colors.grey[300],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                if (participantImages.isEmpty)
                                  CircleAvatar(
                                    radius: 16.r,
                                    backgroundColor: Colors.grey[300],
                                    child: Icon(Icons.person, size: 20.sp),
                                  ),

                                UIHelper.horizontalSpace(8.w),

                                // Dynamic names
                                Expanded(
                                  child: Text(
                                    namesText.isNotEmpty
                                        ? namesText
                                        : "No participants",
                                    style: TextFontStyle
                                        .headline16w400c52595FsfPro
                                        .copyWith(color: AppColor.c6C757D),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(28.h),
            Text("Bookings", style: TextFontStyle.headline18w500c1A1A1AsfPro),
            UIHelper.verticalSpace(16.h),
            SizedBox(
              height: 62.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,
                itemBuilder: (context, index) {
                  var item = dates[index];
                  return CustomBookingDateWidget(
                    onTap: () {
                      setState(() {
                        isSelectedDate = index;
                      });
                    },
                    day: item['day']!,
                    date: item['date']!,
                    borderColor:
                        isSelectedDate == index
                            ? Colors.transparent
                            : AppColor.cDFE2F0,
                    bgColor:
                        isSelectedDate == index
                            ? AppColor.c2C3E50
                            : AppColor.cFFFFFF,
                    textStyle:
                        isSelectedDate == index
                            ? TextFontStyle.headline14w400c52595FsfPro.copyWith(
                              color: AppColor.cFFFFFF,
                            )
                            : TextFontStyle.headline14w400c52595FsfPro,
                  );
                },
              ),
            ),

            UIHelper.verticalSpace(14.h),
            Text(
              "${dates[isSelectedDate]['day']}, July ${dates[isSelectedDate]['date']}",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),

            UIHelper.verticalSpace(16.h),
            StreamBuilder(
              stream: getBookingRx.getBookingStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  BookingResponse response = snapShot.data;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: response.data?.length,
                    itemBuilder: (context, index) {
                      final data = response.data?[index];
                      return CustomBookingCardTileWidget(
                        title: data?.bookingName ?? "",
                        time:
                            "${data?.startTime ?? ""} - ${data?.endTime ?? ""}",
                        confirmation: data?.confirmationNumber ?? "",
                        iconPath: Assets.icons.planIcon,
                        onTap: () {
                          NavigationService.navigateToWithArgs(
                            Routes.bookingCardDetailsScreen,
                            {
                              'titile': data?.bookingName ?? "",
                              'id': data?.id ?? '',
                            },
                          );
                        },
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          //  showPickImageBottomSheet(context, imagePath);
          //  showEditTripDialog(context: context);
          showAddbookingDialog(context: context);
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
      ),
    );
  }
}
