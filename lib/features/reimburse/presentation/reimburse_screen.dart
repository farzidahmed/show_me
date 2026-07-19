import 'dart:developer';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse/presentation/widget/custom_reimburse_card_widget.dart';
import 'package:claradonaldson_app/features/travel_expense_list/model/reimburse_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReimburseScreen extends StatefulWidget {
  const ReimburseScreen({super.key});

  @override
  State<ReimburseScreen> createState() => _ReimburseScreenState();
}

class _ReimburseScreenState extends State<ReimburseScreen> {
  final List<String> images = [
    'https://www.georgetown.edu/wp-content/uploads/2022/02/Jkramerheadshot-scaled-e1645036825432-1050x1050-c-default.jpg',
    "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: reimburseBalanceRx.getReimburseBalance,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return SizedBox.shrink();
        } else if (snapShot.hasData) {
          ReimburseBalanceResponse response = snapShot.data;

          // if (response.data == null || response.data!.yourDebts!.isEmpty) {
          //   return Text(
          //     "You owe Not Found",
          //     style: TextFontStyle.headline16w500C9A9A9AsfPro,
          //   );
          // }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpaceMedium,
              Text(
                "Your Debts",
                style: TextFontStyle.headline16w500cFFFFFFsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpaceMedium,
              ReimburseCard(
                imageUrl:
                    (response.data?.yourDebt?.fromUserAvatar != null &&
                            response.data!.yourDebt!.fromUserAvatar!.isNotEmpty)
                        ? response.data!.yourDebt!.fromUserAvatar!
                        : (getProfileRx.profileImage?.isNotEmpty == true
                            ? getProfileRx.profileImage!
                            : '"https://curieoncology.com.sg/wp-content/uploads/21-214439_free-high-quality-person-icon-default-profile-picture.png"'),

                textPrefix:
                    response.data?.yourDebt?.sentence ?? "Nothing to Reimburse",
                // personName: "Clara",
                // amount: "\$ ${response.data?.yourDebt?.amount ?? 0}",
                buttonText: "Reimburse",
                onPressed:
                    response.data?.yourDebt?.sentence?.isNotEmpty == true
                        ? () {
                          NavigationService.navigateToWithArgs(
                            Routes.reimbursePayScreen,
                            {
                              "tripId":
                                  response.data?.yourDebt?.expenseId ?? "",
                            },
                          );
                          log("Reimburse button tapped!");
                        }
                        : () {
                          ToastUtil.showLongToast(
                            "No debt information available",
                          );
                        },
              ),
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              UIHelper.verticalSpace(28.h),
              Text(
                "Other Reimbursements ",
                style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
                  color: AppColor.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpaceMedium,
              if (response.data?.otherReimbursements == null ||
                  response.data!.otherReimbursements!.isEmpty)
                Padding(
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  padding: EdgeInsets.only(top: 96.h),
                  child: Center(
                    child: Text(
                      "No reimbursements yet",
                      style: TextFontStyle.headline16w500C9A9A9AsfPro,
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: response.data?.otherReimbursements?.length,
                  itemBuilder: (context, index) {
                    final othersUser =
                        response.data?.otherReimbursements?[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 16.w),
                      padding: EdgeInsets.symmetric(
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        vertical: 16.h,
                        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                        horizontal: 16.w,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.cFFFFFF,
                        borderRadius: BorderRadius.circular(14.h),
                        border: Border.all(color: AppColor.cE2E5F0),
                      ),
                      child: Row(
                        spacing: 24.w,
                        children: [
                          // SizedBox(
                          //   height: 32.h,
                          //   width: (images.length * 24 + 16).toDouble(),
                          //   child: Stack(
                          //     clipBehavior: Clip.none,
                          //     children: List.generate(images.length, (index) {
                          //       return Positioned(
                          //         left: index * 24,
                          //         child: CircleAvatar(
                          //           radius: 16,
                          //           backgroundImage: NetworkImage(images[index]),
                          //         ),
                          //       );
                          //     }),
                          //   ),
                          // ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              CustomNetworkImage(
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                height: 32.h,
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                width: 32.h,
                                borderRadius: 100.r,
                                urls: othersUser?.fromUserAvatar ?? "",
                                // "https://www.georgetown.edu/wp-content/uploads/2022/02/Jkramerheadshot-scaled-e1645036825432-1050x1050-c-default.jpg",
                              ),
                              Positioned(
                                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                left: 16.w,
                                child: CustomNetworkImage(
                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                  height: 32.h,
                                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                  width: 32.h,
                                  borderRadius: 100.r,
                                  urls: othersUser?.toUserAvatar ?? "",
                                  //  "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg",
                                ),
                              ),
                            ],
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      "${othersUser?.fromUserName ?? ""} owes ${othersUser?.toUserName ?? ""}",
                                      style: TextFontStyle
                                          .headline16w500C9A9A9AsfPro
                                          .copyWith(color: AppColor.c1A1A1A),
                                    ),
                                    // SvgPicture.asset(
                                    //   Assets.icons.editIcon4,
                                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                                    //   width: 16.w,
                                    // ),
                                  ],
                                ),
                                Text(
                                  "\$${othersUser?.amount ?? 0}",
                                  style:
                                      TextFontStyle.headline18w500c1A1A1AsfPro,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
