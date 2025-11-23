import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_add_to_list_tile_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_filter_row_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_tag_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/loading_helper.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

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
  void initState() {
    getTodosListRx.getTOdos(id: 1, status: "all");
    getTodosListRx.getTOdos(id: 1, status: "mine");
    getTodosListRx.getTOdos(id: 1, status: "complete");
    super.initState();
  }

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

                      if (index == 0) {
                        getTodosListRx.getTOdos(id: 1, status: "all");
                      } else if (index == 1) {
                        getTodosListRx.getTOdos(id: 1, status: "mine");
                      } else if (index == 2) {
                        getTodosListRx.getTOdos(id: 1, status: "completed");
                      }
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
                ? _buildAllMethod()
                : seletedIndex == 1
                ? _buildMineMethod()
                : _buildCompletedMethod(),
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

  //>>>>>>>>>>>>>>>>>>>Completed<<<<<<<<<<<<<<<<<<<<<<<<
  Widget _buildCompletedMethod() {
    return StreamBuilder(
      stream: getTodosListRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return Center(child: Lottie.asset(Assets.lottie.loading));
        } else if (snapShot.hasData) {
          TodosResponse response = snapShot.data;
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final complete = response.data?[index];
              final bool isSelected = _selectedIndexes.contains(index);
              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: CustomAddToDoListTileWidget(
                  titile: complete?.title ?? '',
                  date: complete?.dueDate ?? "",
                  name: complete?.assignedToUsername.toString() ?? "",
                  icons: Assets.icons.selectedRation,

                  isIcons: true,
                  onTap: () {},
                  iconTap: () {},
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  //>>>>>>>>>>>>>>>>>>>mine<<<<<<<<<<<<<<<<<<<<<<<<
  Widget _buildMineMethod() {
    return StreamBuilder(
      stream: getTodosListRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return Center(child: Lottie.asset(Assets.lottie.loading));
        } else if (snapShot.hasData) {
          TodosResponse response = snapShot.data;
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final mineTodo = response.data?[index];
              final bool isSelected = _selectedIndexes.contains(index);
              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: CustomAddToDoListTileWidget(
                  titile: mineTodo?.title ?? '',
                  date: mineTodo?.dueDate ?? "",
                  name: mineTodo?.assignedToUsername.toString() ?? "",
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
                  iconTap: () {},
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  //>>>>>>>>>>>>>>>>>>>all<<<<<<<<<<<<<<<<<<<<<<<<
  Widget _buildAllMethod() {
    return StreamBuilder(
      stream: getTodosListRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return Center(child: Lottie.asset(Assets.lottie.loading));
        } else if (snapShot.hasData) {
          TodosResponse response = snapShot.data;
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final allList = response.data?[index];
              bool isSelected = _selectedIndexes.contains(allList?.id ?? "");

              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: CustomAddToDoListTileWidget(
                  titile: allList?.title ?? '',
                  date: allList?.dueDate ?? "",
                  name: allList?.assignedToUsername.toString() ?? "",
                  icons:
                      isSelected
                          ? Assets.icons.selectedRation
                          : Assets.icons.unselectedRatio,
                  isIcons: true,
                  onTap: () {
                    toggleTodoRx
                        .toggleTodo(id: allList?.id ?? 0)
                        .waitingForSucess()
                        .then((success) {
                          if (success) {
                            ToastUtil.showLongToast(
                              "Todo is complete successfully",
                            );
                            getTodosListRx.getTOdos(id: 1, status: 'complete');
                            setState(() {
                              if (_selectedIndexes.contains(allList?.id)) {
                                _selectedIndexes.remove(allList?.id);
                              } else {
                                _selectedIndexes.add(allList!.id!);
                              }
                            });
                          }
                        });
                  },
                  iconTap: () {},
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
