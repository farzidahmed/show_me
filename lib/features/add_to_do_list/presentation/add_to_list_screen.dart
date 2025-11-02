import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/common/custom_container_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_filter_row_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AddToListScreen extends StatefulWidget {
  const AddToListScreen({super.key});

  @override
  State<AddToListScreen> createState() => _AddToListScreenState();
}

class _AddToListScreenState extends State<AddToListScreen> {
  int seletedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: CustomAppBarWidget(titile: "Greek Islands Tasks"),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            UIHelper.verticalSpace(20.h),
            TagFilterRow(
              tags: ["All", "Mine", "Completed"],
              onSelected: (index) {},
            ),
            UIHelper.verticalSpace(12.h),
            Align(
              alignment: Alignment.centerRight,
              child: SvgPicture.asset(Assets.icons.editIcon4, width: 24.w),
            ),

            UIHelper.verticalSpace(12.h),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: GestureDetector(
                    onTap: () {},
                    child: CustomContainerWidget(
                      child: Row(
                        spacing: 12.w,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.unselectedRatio,
                            width: 16.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Buy souvenirs in Oia",
                                  style: TextFontStyle
                                      .headline16w400c52595FsfPro
                                      .copyWith(color: AppColor.c1A1A1A),
                                ),
                                Text(
                                  "Jul 15, 2025",
                                  style: TextFontStyle
                                      .headline14w400c6C757DsfPro
                                      .copyWith(color: AppColor.c6C757D),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "Saima",
                            style: TextFontStyle.headline14w400c3D4040sfPro
                                .copyWith(color: AppColor.c0D9488),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
