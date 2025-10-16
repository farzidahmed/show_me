import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/booking_card_details/presentation/widget/custom_flight_card_widget.dart';
import 'package:claradonaldson_app/features/booking_card_details/presentation/widget/custom_passport_card_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BookingCardDetailsScreen extends StatefulWidget {
  const BookingCardDetailsScreen({super.key});

  @override
  State<BookingCardDetailsScreen> createState() =>
      _BookingCardDetailsScreenState();
}

class _BookingCardDetailsScreenState extends State<BookingCardDetailsScreen> {
  @override
  Widget build(BuildContext context) {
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
                "Flight to Athens",
                style: TextFontStyle.headline20w600c1A1A1AsfPro,
              ),
            ),
            GestureDetector(
              onTap: () {
                showEditBookingDialog(context: context);
              },
              child: SvgPicture.asset(Assets.icons.editIcon4, width: 24.w),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomFlightCard(
              airlineName: "Aegean Airlines",
              flightNumber: "A3 402",
              date: "Monday, July 15",
              timeRange: "6:30 AM - 2:15 PM",
              airportName: "Athens International Airport (ATH)",
              confirmationCode: "ABC123",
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
            PassportCardWidget(
              country: "United States",
              number: "123456789",
              expiryDate: "May 15, 2028",
              status: "Valid",
              iconPath: Assets.icons.pass,
            ),
          ],
        ),
      ),
    );
  }
}
