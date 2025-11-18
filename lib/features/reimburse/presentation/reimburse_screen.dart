import 'dart:developer';

import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/reimburse/presentation/widget/custom_reimburse_card_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Your Debts",
          style: TextFontStyle.headline16w500cFFFFFFsfPro.copyWith(
            color: AppColor.c1A1A1A,
          ),
        ),
        UIHelper.verticalSpace(16.h),
        ReimburseCard(
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVQuPfbzo4ZVuWBAr-zXFgaIAIqlwkAnrDkA&s",
          textPrefix: "You owe",
          personName: "Clara",
          amount: "\$150.00",
          buttonText: "Reimburse",
          onPressed: () {
            log("Reimburse button tapped!");
          },
        ),
        UIHelper.verticalSpace(58.h),
        Text(
          "Other Reimbursements ",
          style: TextFontStyle.headline16w500C9A9A9AsfPro.copyWith(
            color: AppColor.c1A1A1A,
          ),
        ),
        UIHelper.verticalSpace(16.h),
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(bottom: 16.w),
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColor.cFFFFFF,
                borderRadius: BorderRadius.circular(14.h),
                border: Border.all(color: AppColor.cE2E5F0),
              ),
              child: Row(
                children: [
                  SizedBox(
                    height: 32.h,
                    width: (images.length * 24 + 16).toDouble(),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: List.generate(images.length, (index) {
                        return Positioned(
                          left: index * 24,
                          child: CircleAvatar(
                            radius: 16,
                            backgroundImage: NetworkImage(images[index]),
                          ),
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              "Dominic owes Clara",
                              style: TextFontStyle.headline16w500C9A9A9AsfPro
                                  .copyWith(color: AppColor.c1A1A1A),
                            ),
                            SvgPicture.asset(
                              Assets.icons.editIcon4,
                              width: 20.w,
                            ),
                          ],
                        ),
                        Text(
                          "\$120.00",
                          style: TextFontStyle.headline18w500c1A1A1AsfPro,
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
  }
}
