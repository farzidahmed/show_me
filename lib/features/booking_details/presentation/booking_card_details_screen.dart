import 'dart:developer';

import 'package:claradonaldson_app/common/document_viewer_screen.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_flight_card_widget.dart';
import 'package:claradonaldson_app/features/booking_details/presentation/widget/custom_passport_card_widget.dart';
import 'package:claradonaldson_app/features/trip_details/model/booking_details.response.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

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
    //  getdocumentsRx.getDocuments();
    super.initState();
  }

  launchURL(String url) async {
    final String googleMapslocationUrl = url;

    final String encodedURl = Uri.encodeFull(googleMapslocationUrl);

    if (await canLaunch(encodedURl)) {
      await launch(encodedURl);
    } else {
      print('Could not launch $encodedURl');
      throw 'Could not launch $encodedURl';
    }
  }

  LatLng getLatLngFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final q = uri.queryParameters['q'];
      if (q == null) return LatLng(23.777176, 90.399452); // default Dhaka
      final parts = q.split(',');
      if (parts.length != 2) return LatLng(23.777176, 90.399452);
      final lat = double.tryParse(parts[0]) ?? 23.777176;
      final lng = double.tryParse(parts[1]) ?? 90.399452;
      return LatLng(lat, lng);
    } catch (e) {
      log('Error parsing URL: $e');
      return LatLng(23.777176, 90.399452); // default
    }
  }

  Future<void> launchWebsite(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication, // browser‑এ open হবে
    )) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    log("booking id is ${widget.id}");
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 12.w,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
              ),
              Expanded(
                child: Text(
                  widget.titile,
                  //   textAlign: TextAlign.center,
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
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: StreamBuilder(
            stream: getBookingDetailsRx.getTripDetailsStream,
            builder: (context, snapShot) {
              if (snapShot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapShot.hasData) {
                GetBookingDetailsResponse response = snapShot.data;
                String formatTime(String time) {
                  if (time.isEmpty) return "";

                  final parsedTime = DateFormat("HH:mm:ss").parse(time);
                  return DateFormat("HH:mm").format(parsedTime);
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFlightCard(
                      date:
                          (response.data?.dateFormatted == null ||
                                  response.data!.dateFormatted!.isEmpty)
                              ? (response.data?.endDateFormatted == null ||
                                      response.data!.endDateFormatted!.isEmpty
                                  ? "N/A"
                                  : response.data!.endDateFormatted!)
                              : (response.data?.endDateFormatted == null ||
                                      response.data!.endDateFormatted!.isEmpty)
                                  ? response.data!.dateFormatted!
                                  : (response.data!.dateFormatted == response.data!.endDateFormatted
                                      ? response.data!.dateFormatted!
                                      : "${response.data!.dateFormatted} - ${response.data!.endDateFormatted}"),
                      timeRange:
                          (response.data?.startTimeFormatted == null ||
                                  response.data!.startTimeFormatted!.isEmpty)
                              ? (response.data?.endTimeFormatted == null ||
                                      response.data!.endTimeFormatted!.isEmpty
                                  ? "N/A"
                                  : response.data!.endTimeFormatted!)
                              : (response.data?.endTimeFormatted == null ||
                                  response.data!.endTimeFormatted!.isEmpty)
                              ? response.data!.startTimeFormatted!
                              : (response.data!.startTimeFormatted == response.data!.endTimeFormatted
                                  ? response.data!.startTimeFormatted!
                                  : "${response.data!.startTimeFormatted} - ${response.data!.endTimeFormatted}"),
                      airportName: response.data?.destination ?? "N/A",
                      confirmationCode: response.data?.confirmationNumber ?? "",
                      bookingType: response.data?.bookingName ?? "N/A",
                      iconPath: response.data?.icon ?? "",
                      travelNotes: response.data?.travelNotes ?? "N/A",
                      destination: response.data?.destination ?? "N/A",
                    ),
                    UIHelper.verticalSpaceMediumLarge,
                    // Text(
                    //   "Location",
                    //   style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                    //     color: AppColor.c1A1A1A,
                    //   ),
                    // ),
                    // UIHelper.verticalSpaceSmall,
                    // Container(
                    //   height: 200.h,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(14.r),
                    //   ),
                    //   child: ClipRRect(
                    //     borderRadius: BorderRadius.circular(14.r),
                    //     child: GoogleMap(
                    //       mapToolbarEnabled: true,
                    //       initialCameraPosition: CameraPosition(
                    //         target: getLatLngFromUrl(
                    //           response.data?.actions?.openMap?.url ?? "N/A",
                    //         ),
                    //         zoom: 14,
                    //       ),
                    //       mapType: MapType.normal,
                    //       myLocationEnabled: true,
                    //       myLocationButtonEnabled: true,
                    //       zoomControlsEnabled: true,
                    //     ),
                    //   ),
                    // ),
                    // UIHelper.verticalSpaceMediumLarge,
                    Text(
                      "Attachments",
                      style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                        color: AppColor.c1A1A1A,
                      ),
                    ),

                    UIHelper.verticalSpaceSmall,
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: response.data?.attachments?.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final docs = response.data?.attachments?[index];
                        return Padding(
                          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: GestureDetector(
                            onTap: () {
                              final fileUrl = docs?.file?.toString() ?? "";
                              if (fileUrl.isEmpty) {
                                ToastUtil.showLongToast(
                                  "No file uploaded for this document",
                                );
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => DocumentViewerScreen(
                                        fileUrl: fileUrl,
                                        title: docs?.title ?? "Document",
                                      ),
                                ),
                              );
                            },
                            child: PassportCardWidget(
                              country: docs?.location ?? "",
                              number: docs?.number ?? "",
                              expiryDate:
                                  "${docs?.issueDate ?? ""} - ${docs?.expiryDate ?? ""}",
                              status: "",
                              iconPath: docs?.icon ?? "",
                              tile: docs?.title ?? "",
                            ),
                          ),
                        );
                      },
                    ),

                    //  UIHelper.verticalSpaceSmall,
                    GestureDetector(
                      onTap: () {
                        showAttachnmentDocuments(
                          context: context,
                          id: widget.id,
                        );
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
                                  style: TextFontStyle
                                      .headline16w200cA0A4B8sfPro
                                      .copyWith(color: AppColor.c6C757D),
                                ),

                                Container(
                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                  padding: EdgeInsets.all(16.sp),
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
                  ],
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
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
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(vertical: 16.h),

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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            SvgPicture.asset(img, width: 16.w),
            Text(text, style: TextFontStyle.headline16w400c52595FsfPro),
          ],
        ),
      ),
    );
  }
}
