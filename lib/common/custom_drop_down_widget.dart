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
    // ✅ Create a ValueNotifier with the current selectedValue
    // Since it's a StatelessWidget, this will be recreated on every rebuild from parent
    final valueListenable = ValueNotifier<String?>(selectedValue);

    return Container(
      height: height ?? 50.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColor.cFFFFFF),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          valueListenable: valueListenable, // ✅ Added valueListenable
          selectedItemBuilder: (context) {
            return items.map((String item) {
              int index = items.indexOf(item);
              return Text(
                displayItems != null && displayItems!.length > index
                    ? displayItems![index]
                    : item,
                style: TextStyle(
                  color:
                      AppColor.c1A1A1A, // ✅ Visible on light button background
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              );
            }).toList();
          },
          iconStyleData: IconStyleData(
            icon: Padding(
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: SvgPicture.asset(Assets.icons.arrowDown),
            ),
          ),
          isExpanded: true,
          hint: Text(
            hintText,
            style: TextStyle(
              color: AppColor.c6C757D,
              fontSize: 13.sp,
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
            // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          ),
          items: List.generate(
            items.length,
            (index) => DropdownItem<String>(
              value: items[index], // actual value (userId)
              child: Text(
                displayItems != null && displayItems!.length > index
                    ? displayItems![index] // display text (fullName)
                    : items[index], // fallback to value if no displayItems
                style: TextStyle(
                  color:
                      AppColor
                          .c1A1A1A, // ✅ Selected text should be white or visible
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          onChanged: (val) {
            valueListenable.value = val; // Update local notifier
            onChanged(val); // Call parent callback
          },
        ),
      ),
    );
  }
}
