
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/features/travel_expense_list/presentation/widget/custom_selected_tap_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomToggleRow extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final Function(int) onSelectionChanged;

  /// Optional: to customize colors
  final Color selectedBgColor;
  final Color unselectedBgColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;

  const CustomToggleRow({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelectionChanged,
    this.selectedBgColor = AppColor.c2C3E50,
    this.unselectedBgColor = AppColor.cFFFFFF,
    this.selectedTextColor = AppColor.cFFFFFF,
    this.unselectedTextColor = AppColor.c1A1A1A,
    this.selectedBorderColor = Colors.transparent,
    this.unselectedBorderColor = AppColor.cE2E5F0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        options.length,
        (index) => Padding(
          padding: EdgeInsets.only(right: 8.w),
          child: CustomSelectedTapWidget(
            bg: selectedIndex == index ? selectedBgColor : unselectedBgColor,
            borderColor:
                selectedIndex == index
                    ? selectedBorderColor
                    : unselectedBorderColor,
            titile: options[index],
            textColor:
                selectedIndex == index
                    ? selectedTextColor
                    : unselectedTextColor,
            onTap: () => onSelectionChanged(index),
          ),
        ),
      ),
    );
  }
}
