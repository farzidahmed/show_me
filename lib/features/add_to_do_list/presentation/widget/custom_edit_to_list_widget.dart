import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/model/to_dos_response.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_add_to_list_tile_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:claradonaldson_app/networks/api_access.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class CustomEditToListWidget extends StatefulWidget {
  final int tripId;
  const CustomEditToListWidget({super.key, required this.tripId});

  @override
  State<CustomEditToListWidget> createState() => _CustomEditToListWidgetState();
}

class _CustomEditToListWidgetState extends State<CustomEditToListWidget> {
  int? selectedIndex;
  int? selectedTodoId;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Select a To-Do",
                style: TextFontStyle.headline20w600c2C3E50fPro,
              ),
              GestureDetector(
                onTap: () {
                  NavigationService.goBack;
                },
                child: Icon(Icons.close),
              ),
            ],
          ),
          UIHelper.verticalSpace(28.h),
          StreamBuilder(
            stream: getTodosListRx.getTripDetailsStream,
            builder: (context, snapShot) {
              if (snapShot.connectionState == ConnectionState.waiting) {
                return Center(child: Lottie.asset(Assets.lottie.loading));
              } else if (snapShot.hasData) {
                TodosResponse response = snapShot.data;

                if (response.data == null || response.data!.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.only(top: 200.h),
                    child: Center(
                      child: Text(
                        "Todo not found",
                        style: TextFontStyle.headline24w600cA0A4B8sfPro,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: response.data?.length,
                  itemBuilder: (context, index) {
                    final allList = response.data?[index];

                    //    bool isSelected = _selectedIndexes.contains(allList?.id ?? "");

                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: CustomAddToDoListTileWidget(
                        titile: allList?.title ?? '',
                        date: allList?.dueDate ?? "",
                        name: allList?.assignedToUsername.toString() ?? "",
                        icons:
                            (selectedTodoId == allList?.id)
                                ? Assets.icons.selectedRation
                                : Assets.icons.unselectedRatio,
                        isIcons: true,
                        onTap: () {
                          setState(() {
                            selectedTodoId = allList?.id; // store selected id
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
          ),

          Align(
            alignment: Alignment.bottomRight,
            child: SizedBox(
              width: 104.w,
              child: CustomButton(
                onTap: () {
                  if (selectedTodoId != null) {
                    NavigationService.goBack;
                    // showEditTodoDialog(
                    //   context: context,
                    //   id: selectedTodoId ?? 0,
                    // );
                    showEditTodoDialog(
                      context: context,
                      id: widget.tripId,
                      todosId: selectedTodoId ?? 0,
                    );
                  } else {
                    ToastUtil.showLongToast("Please select a to-do");
                  }

                  //  NavigationService.navigateToWithArgs(Routes.e, map)
                },
                btnName: "Edit",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
