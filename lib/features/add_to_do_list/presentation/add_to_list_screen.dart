import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/common/custom_container_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_filter_row_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_tag_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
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
  final Set<int> _selectedIndexes = {};
  final Set<int> _selectedMineIndexes = {};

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TagFilterRow(
                  tags: ["All", "Mine", "Completed"],
                  onSelected: (index) {
                    setState(() {
                      seletedIndex = index;
                    });
                  },
                ),
                CustomTagWidget(
                  horizontal: 9.h,
                  vertivcal: 9.h,
                  borderRadius: 100.r,
                  isImg: true,
                  backgroundColor: AppColor.cFFFFFF,

                  borderColor: AppColor.cE2E5F0,

                  onTap: () {
                    NavigationService.navigateTo(Routes.groupChatScreen);
                  },
                ),
              ],
            ),
            UIHelper.verticalSpace(12.h),
            GestureDetector(
              onTap: () {
                //     showEditTodoDialog(context: context);
                showEditTodoList(context: context);
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: SvgPicture.asset(Assets.icons.editIcon4, width: 24.w),
              ),
            ),

            UIHelper.verticalSpace(12.h),
            seletedIndex == 0
                ? ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    final bool isSelected = _selectedIndexes.contains(index);
                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: CustomAddToDoListTileWidget(
                        titile: 'Buy souvenirs in Oia',
                        date: 'Jul 15, 2025',
                        name: 'Saima',
                        icons:
                            isSelected
                                ? Assets.icons.selectedRation
                                : Assets.icons.unselectedRatio,
                        isIcons: true,
                        onTap: () {
                          setState(() {
                            // toggle selection
                            if (isSelected) {
                              _selectedIndexes.remove(index);
                            } else {
                              _selectedIndexes.add(index);
                            }
                          });
                        },
                      ),
                    );
                  },
                )
                : seletedIndex == 1
                ? ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    final bool isSelectedMine = _selectedMineIndexes.contains(
                      index,
                    );

                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: CustomAddToDoListTileWidget(
                        titile: 'Buy souvenirs in Oia',
                        date: 'Jul 15, 2025',
                        name: 'Saima',
                        isIcons: true,
                        icons:
                            isSelectedMine
                                ? Assets.icons.selectedRation
                                : Assets.icons.unselectedRatio,
                        onTap: () {
                          setState(() {
                            if (isSelectedMine) {
                              _selectedMineIndexes.remove(index);
                            } else {
                              _selectedMineIndexes.add(index);
                            }
                          });
                        },
                      ),
                    );
                  },
                )
                : ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: CustomAddToDoListTileWidget(
                        titile: 'Buy souvenirs in Oia',
                        date: 'Jul 15, 2025',
                        name: 'Saima',
                        icons: Assets.icons.selectedRation,

                        isIcons: true,

                        onTap: () {},
                      ),
                    );
                  },
                ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          //  showPickImageBottomSheet(context, imagePath);
          showAddToListDialog(context: context);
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

class CustomAddToDoListTileWidget extends StatelessWidget {
  final String titile;
  final String date;
  final String name;
  final String icons;
  final bool? isIcons;
  final VoidCallback onTap;
  const CustomAddToDoListTileWidget({
    super.key,
    required this.titile,
    required this.date,
    required this.name,
    required this.icons,
    this.isIcons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainerWidget(
        child: Row(
          spacing: 12.w,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            isIcons == true
                ? SvgPicture.asset(icons, width: 16.w)
                : const SizedBox.shrink(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titile,
                    style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                      color: AppColor.c1A1A1A,
                    ),
                  ),
                  Text(
                    date,
                    style: TextFontStyle.headline14w400c6C757DsfPro.copyWith(
                      color: AppColor.c6C757D,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              name,
              style: TextFontStyle.headline14w400c3D4040sfPro.copyWith(
                color: AppColor.c0D9488,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
