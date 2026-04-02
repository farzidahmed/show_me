import 'dart:developer';

import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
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
  final int id;
  final String tile;
  const AddToListScreen({super.key, required this.id, required this.tile});

  @override
  State<AddToListScreen> createState() => _AddToListScreenState();
}

class _AddToListScreenState extends State<AddToListScreen> {
  int seletedIndex = 0;
  final Set<int> _selectedIndexes = {};
  //  final Set<int> _selectedMineIndexes = {};
  @override
  void initState() {
    getTodosListRx.getTOdos(id: widget.id, status: "all");
    getTodosListRx.getTOdos(id: widget.id, status: "mine");
    getTodosListRx.getTOdos(id: widget.id, status: "complete");
    getFatchPersonRx.getFatchPerson(id: widget.id);

    super.initState();
  }

  bool _hasAllTodos = false;
  @override
  Widget build(BuildContext context) {
    log("id is >>>>>>>>${widget.id}");
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: CustomAppBarWidget(titile: widget.tile),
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
                        getTodosListRx.getTOdos(id: widget.id, status: "all");
                      } else if (index == 1) {
                        getTodosListRx.getTOdos(id: widget.id, status: "mine");
                      } else if (index == 2) {
                        getTodosListRx.getTOdos(
                          id: widget.id,
                          status: "completed",
                        );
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
                    NavigationService.navigateToWithArgs(
                      Routes.groupChatScreen,
                      {"tripId": widget.id},
                    );
                  },
                ),
              ],
            ),
            UIHelper.verticalSpace(12.h),
            if (_hasAllTodos)
              GestureDetector(
                onTap: () {
                  //     showEditTodoDialog(context: context);
                  showEditTodoList(context: context, tripId: widget.id);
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
          showAddToListDialog(context: context, id: widget.id);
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
          if (response.data == null || response.data!.isEmpty) {
            return Padding(
              padding: EdgeInsetsGeometry.only(top: 200.r),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(Assets.icons.sfd),

                    Text(
                      "No To-Do's",
                      style: TextFontStyle.headline24w600cA0A4B8sfPro.copyWith(
                        color: AppColor.c6C757D,
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    Text(
                      "Create your first trip to add your To-Do",
                      style: TextFontStyle.headline16w400c52595FsfPro.copyWith(
                        color: AppColor.c6C757D,
                      ),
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
              final complete = response.data?[index];
              //   final bool isSelected = _selectedIndexes.contains(index);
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
          if (response.data == null || response.data!.isEmpty) {
            return Padding(
              padding: EdgeInsetsGeometry.only(top: 200.r),
              child: Center(child: SvgPicture.asset(Assets.icons.noTo)),
            );
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final mineTodo = response.data?[index];
              //   final mineTodo = response.data?[index];

              bool apiCompleted = mineTodo?.isCompleted == true;
              bool isSelected =
                  apiCompleted || _selectedIndexes.contains(mineTodo?.id);
              // final bool isSelected = _selectedIndexes.contains(index);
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
          if (response.data == null || response.data!.isEmpty) {
            return Padding(
              padding: EdgeInsetsGeometry.only(top: 200.r),
              child: Center(child: SvgPicture.asset(Assets.icons.noTo)),
            );
          }
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final hasTodos = response.data != null && response.data!.isNotEmpty;
            if (_hasAllTodos != hasTodos) {
              setState(() {
                _hasAllTodos = hasTodos;
              });
            }
          });
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final allList = response.data?[index];

              bool apiCompleted = allList?.isCompleted == true;
              bool isSelected =
                  apiCompleted || _selectedIndexes.contains(allList?.id);

              //    bool isSelected = _selectedIndexes.contains(allList?.id ?? "");

              return Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Dismissible(
                  key: ValueKey(response.data?[index]),
                  onDismissed: (direction) {
                    deleteTodoRx
                        .deleteTodo(id: allList?.id ?? 0)
                        .waitingForSucess()
                        .then((sucess) {
                          if (sucess) {
                            ToastUtil.showLongToast(
                              "To-Do remove successfully",
                            );
                            getTodosListRx.getTOdos(
                              id: widget.id,
                              status: "all",
                            );
                            getTodosListRx.getTOdos(
                              id: widget.id,
                              status: "mine",
                            );
                            getTodosListRx.getTOdos(
                              id: widget.id,
                              status: "complete",
                            );
                          }
                        });
                  },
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
                              getTodosListRx.getTOdos(
                                id: widget.id,
                                status: "all",
                              );
                              getTodosListRx.getTOdos(
                                id: widget.id,
                                status: "mine",
                              );
                              getTodosListRx.getTOdos(
                                id: widget.id,
                                status: "complete",
                              );
                              // getTodosListRx.getTOdos(
                              //   id: widget.id,
                              //   status: 'complete',
                              // );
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
