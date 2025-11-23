import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_add_to_list_tile_widget.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomEditToListWidget extends StatefulWidget {
  const CustomEditToListWidget({super.key});

  @override
  State<CustomEditToListWidget> createState() => _CustomEditToListWidgetState();
}

class _CustomEditToListWidgetState extends State<CustomEditToListWidget> {
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: Column(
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
          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index) {
                final bool isSelected = selectedIndex == index;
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
                        selectedIndex = index;
                      });
                    }, iconTap: () {  },
                  ),
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: SizedBox(
              width: 104.w,
              child: CustomButton(
                onTap: () {
                  NavigationService.goBack;
                  showEditTodoDialog(context: context);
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
