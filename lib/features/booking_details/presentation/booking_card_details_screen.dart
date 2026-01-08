import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_flight_card_widget.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_passport_card_widget.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class BookingCardDetailsScreen extends StatefulWidget {
  final int id;
  final String titile;
  const BookingCardDetailsScreen({
    super.key,
    required this.titile,
    required this.id,
  });

  @override
  State<BookingCardDetailsScreen> createState() =>
      _BookingCardDetailsScreenState();
}

class _BookingCardDetailsScreenState extends State<BookingCardDetailsScreen> {
  @override
  void initState() {
    getBookingDetailsRx.getBooking(id: widget.id);
    getdocumentsRx.getDocuments();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log("booking id is ${widget.id}");
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 12.w,
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.goBack;
              },
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 20.w),
            ),
            Expanded(
              child: Text(
                widget.titile,
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
            ),
            GestureDetector(
              onTap: () {
                log("Edit booking>>>>>>>>>>>>>>>${widget.id}");
                showEditBookingDialog(context: context, id: widget.id);
              },
              child: SvgPicture.asset(Assets.icons.editIcon4, width: 24.w),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder(
              stream: getBookingDetailsRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  GetBookingDetailsResponse response = snapShot.data;
                  String formatTime(String time) {
                    if (time.isEmpty) return "";

                    final parsedTime = DateFormat("HH:mm:ss").parse(time);
                    return DateFormat("HH:mm").format(parsedTime);
                  }

                  return CustomFlightCard(
                    airlineName: response.data?.bookingName ?? "",
                    flightNumber: "A3 402",
                    date: response.data?.dateFormatted ?? "",
                    timeRange:
                        "${formatTime(response.data?.startTime ?? "")} - ${formatTime(response.data?.endTime ?? "")}",
                    airportName: "Athens International Airport (ATH)",
                    confirmationCode: response.data?.confirmationNumber ?? "",
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(24.h),
            Text(
              "Location",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: Image.asset(
                  Assets.images.googleMaps2.path,
                  width: 335.w,
                  height: 200.h,
                ),
              ),
            ),
            UIHelper.verticalSpace(24.h),
            Text(
              "Attachments",
              style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                color: AppColor.c1A1A1A,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            StreamBuilder(
              stream: getdocumentsRx.getTripDetailsStream,
              builder: (context, snapShot) {
                if (snapShot.connectionState == ConnectionState.waiting) {
                  return SizedBox.shrink();
                } else if (snapShot.hasData) {
                  DocumentsResponse docs = snapShot.data;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: docs.data?.length,
                    itemBuilder: (context, index) {
                      final documents = docs.data?[index];
                      return Padding(
                        padding: EdgeInsets.only(top: 12.h),
                        child: PassportCardWidget(
                          country: documents?.title ?? "",
                          number: documents?.number ?? "",
                          expiryDate: "May 15, 2028",
                          status: "",
                          iconPath: Assets.icons.pass,
                        ),
                      );
                    },
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),
            UIHelper.verticalSpace(8.h),
            GestureDetector(
              onTap: () {
                showAttachnmentDocuments(context: context, id: widget.id);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: DottedBorder(
                  options: RectDottedBorderOptions(
                    dashPattern: [5, 3],
                    strokeWidth: 1.5,

                    color: AppColor.cE2E5F0,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(16.sp),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Add Document",
                          style: TextFontStyle.headline16w200cA0A4B8sfPro
                              .copyWith(color: AppColor.c6C757D),
                        ),

                        Container(
                          padding: EdgeInsets.all(15.sp),
                          decoration: BoxDecoration(
                            color: AppColor.cEEF1F5,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.add, size: 18.h),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(40.h),
            CustomCheckInButton(
              text: 'Check In Online',
              img: Assets.icons.checkIcons,
              onTap: () {},
            ),
            UIHelper.verticalSpace(16.h),
            CustomCheckInButton(
              text: 'Visit Website',
              img: Assets.icons.earthIcons,
              onTap: () {},
            ),
            UIHelper.verticalSpace(16.h),
            CustomCheckInButton(
              text: 'Open in Maps',
              img: Assets.icons.mapsIcons,
              onTap: () {
                NavigationService.navigateTo(Routes.mapScreen);
              },
            ),
            UIHelper.verticalSpace(20.h),
          ],
        ),
      ),
    );
  }
}

class CustomCheckInButton extends StatelessWidget {
  final String text;
  final String img;
  final VoidCallback onTap;
  const CustomCheckInButton({
    super.key,
    required this.text,
    required this.img,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h),

        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.c2C3E50),
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          spacing: 8.w,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(img, width: 18.w),
            Text(text, style: TextFontStyle.headline16w400c52595FsfPro),
          ],
        ),
      ),
    );
  }
}
