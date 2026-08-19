import 'dart:developer';

import 'package:claradonaldson_app/common/custom_app_bar_widget.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_add_to_list_tile_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_filter_row_widget.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_tag_widget.dart';
import 'package:claradonaldson_app/features/travel_expense/presentation/travel_expense_screen.dart';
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
  bool _hasMineTodos = false;
  bool _hasCompletedTodos = false;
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
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            TagFilterRow(
              tags: ["All", "Mine", "Completed"],
              trailing: CustomTagWidget(
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                horizontal: 8.h,
                vertivcal: 9.h,
                borderRadius: 100.r,
                isImg: true,
                backgroundColor: AppColor.cFFFFFF,
                borderColor: AppColor.cE2E5F0,
                onTap: () {
                  NavigationService.navigateToWithArgs(Routes.groupChatScreen, {
                    "tripId": widget.id,
                  });
                },
              ),
              onSelected: (index) {
                setState(() {
                  seletedIndex = index;

                  if (index == 0) {
                    getTodosListRx.getTOdos(id: widget.id, status: "all");
                  } else if (index == 1) {
                    getTodosListRx.getTOdos(id: widget.id, status: "mine");
                  } else if (index == 2) {
                    getTodosListRx.getTOdos(id: widget.id, status: "complete");
                  }
                });
              },
            ),
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
            if (_hasAllTodos && seletedIndex == 0 ||
                _hasMineTodos && seletedIndex == 1 ||
                _hasCompletedTodos && seletedIndex == 2)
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

            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            UIHelper.verticalSpaceMedium,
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
          // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          padding: EdgeInsets.all(8.sp),
          decoration: BoxDecoration(
            color: AppColor.c3C4D5E,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.add, size: 28.sp, color: AppColor.cFFFFFF),
        ),
      ),
      // : const SizedBox.shrink(),
    );
  }

  //>>>>>>>>>>>>>>>>>>>Completed<<<<<<<<<<<<<<<<<<<<<<<<
  Widget _buildCompletedMethod() {
    return StreamBuilder(
      stream: getTodosListRx.getTripDetailsStream,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapShot.hasData) {
          TodosResponse response = snapShot.data;
          final hasCompletedTodos =
              response.data != null && response.data!.isNotEmpty;
          if (_hasCompletedTodos != hasCompletedTodos) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _hasCompletedTodos = hasCompletedTodos;
                });
              }
            });
          }

          if (response.data == null || response.data!.isEmpty) {
            // DESIGN DOC FIX — Issue #17 (Completed tab):
            // Previously all three tabs showed the same generic message.
            // Per spec each tab needs its own contextual empty-state copy.
            // Completed tab: users expect to see finished items here.
            return CustomEmptyScreenWidget(
              topHeight: 140.h,
              title: 'No completed To-Do’s',
              subTitle: 'No completed To-Do’s yet.',
              icon: Assets.icons.toDoBoldIcon,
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                padding: EdgeInsets.only(bottom: 16.h),
                child: CustomAddToDoListTileWidget(
                  titile: complete?.title ?? '',
                  date: complete?.dueDate ?? "",
                  name: complete?.assignedToUsername.toString() ?? "",
                  icons: Assets.icons.selectedRation,

                  isIcons: true,
                  onTap: () {},
                  iconTap: () {
                    showCustomDialog(
                      context: context,
                      titile: 'Delete?',
                      subTitile: 'Are you sure you want to delete this To-Do?',
                      confirmButtonName: 'Yes',
                      cancleButtonName: 'No',
                      img: '',
                      yesTap: () {
                        deleteTodoRx
                            .deleteTodo(id: complete?.id ?? 0)
                            .waitingForSucess()
                            .then((sucess) {
                              if (sucess) {
                                NavigationService.goBack;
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
                      noTap: () {
                        NavigationService.goBack;
                      },
                    );
                  },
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
          final hasMineTodos =
              response.data != null && response.data!.isNotEmpty;
          if (_hasMineTodos != hasMineTodos) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _hasMineTodos = hasMineTodos;
                });
              }
            });
          }

          if (!hasMineTodos) {
            // DESIGN DOC FIX — Issue #17 (Mine tab):
            // Mine tab: tells the user they haven't personally added anything yet.
            return CustomEmptyScreenWidget(
              topHeight: 140.h,
              title: 'No To-Do’s yet',
              subTitle: 'You haven’t added any To-Do’s yet.',
              icon: Assets.icons.toDoBoldIcon,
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
                // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                padding: EdgeInsets.only(bottom: 16.h),
                child: CustomAddToDoListTileWidget(
                  titile: mineTodo?.title ?? '',
                  date: mineTodo?.dueDate ?? "",
                  name: mineTodo?.assignedToUsername.toString() ?? "",
                  icons:
                      isSelected
                          ? Assets.icons.selectedRation
                          : Assets.icons.unselectedRatio,
                  isIcons: true,
                  onTap: () {},
                  iconTap: () {
                    showCustomDialog(
                      context: context,
                      titile: 'Delete?',
                      subTitile: 'Are you sure you want to delete this To-Do?',
                      confirmButtonName: 'Yes',
                      cancleButtonName: 'No',
                      img: '',
                      yesTap: () {
                        deleteTodoRx
                            .deleteTodo(id: mineTodo?.id ?? 0)
                            .waitingForSucess()
                            .then((sucess) {
                              if (sucess) {
                                NavigationService.goBack;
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
                      noTap: () {
                        NavigationService.goBack;
                      },
                    );
                  },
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
          final hasAllTodos =
              response.data != null && response.data!.isNotEmpty;
          if (_hasAllTodos != hasAllTodos) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _hasAllTodos = hasAllTodos;
                });
              }
            });
          }

          if (!hasAllTodos) {
            // DESIGN DOC FIX — Issue #17 (All tab):
            // All tab: prompts users to create their first to-do using the + button.
            return CustomEmptyScreenWidget(
              topHeight: 140.h,
              title: 'No To-Do’s yet',
              subTitle: 'No To-Do’s yet. Tap + to add one.',
              icon: Assets.icons.toDoBoldIcon,
            );
          }
          return ListView.builder(
            //padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: response.data?.length,
            itemBuilder: (context, index) {
              final allList = response.data?[index];

              bool apiCompleted = allList?.isCompleted == true;
              bool isSelected =
                  apiCompleted || _selectedIndexes.contains(allList?.id);

              //    bool isSelected = _selectedIndexes.contains(allList?.id ?? "");

              return Dismissible(
                key: ValueKey(response.data?[index]),
                onDismissed: (direction) {},
                child: Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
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
                                "To-Do completed successfully",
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
                    iconTap: () {
                      showCustomDialog(
                        context: context,
                        titile: 'Delete?',
                        subTitile:
                            'Are you sure you want to delete this To-Do?',
                        confirmButtonName: 'Yes',
                        cancleButtonName: 'No',
                        img: '',
                        yesTap: () {
                          deleteTodoRx
                              .deleteTodo(id: allList?.id ?? 0)
                              .waitingForSucess()
                              .then((sucess) {
                                if (sucess) {
                                  NavigationService.goBack;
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
                        noTap: () {
                          NavigationService.goBack;
                        },
                      );
                    },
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
