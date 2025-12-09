import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdown extends StatelessWidget {
  final String hintText;
  final List<String> items; // এটা actual values (userId)
  final List<String>? displayItems; // এটা display text (fullName) - NEW
  final String? selectedValue;
  final Function(String?) onChanged;
  final Color? backgroundColor;
  final bool isBorder;
  final Color? dropDownColor;
  final Color? borderColor;
  final double? height;

  const CustomDropdown({
    super.key,
    required this.hintText,
    required this.items,
    this.displayItems, // NEW parameter
    this.selectedValue,
    required this.onChanged,
    this.backgroundColor,
    required this.isBorder,
    this.dropDownColor,
    this.borderColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 50.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: AppColor.cFFFFFF),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2(
          iconStyleData: IconStyleData(
            icon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: SvgPicture.asset(Assets.icons.arrowDown),
            ),
          ),
          isExpanded: true,
          value: selectedValue,
          hint: Text(
            hintText,
            style: TextStyle(
              color: AppColor.c6C757D,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 200.h,
            decoration: BoxDecoration(
              color: dropDownColor ?? const Color(0xFF121417),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          menuItemStyleData: MenuItemStyleData(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
          ),
          items: List.generate(
            items.length,
            (index) => DropdownMenuItem<String>(
              value: items[index], // actual value (userId)
              child: Text(
                displayItems != null && displayItems!.length > index
                    ? displayItems![index] // display text (fullName)
                    : items[index], // fallback to value if no displayItems
                style: TextStyle(
                  color: AppColor.c6C757D,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}