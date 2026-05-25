import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TagFilterRow extends StatefulWidget {
  final List<String> tags;
  final ValueChanged<int>? onSelected;
  final int initialIndex;
  final bool includeIcon;

  const TagFilterRow({
    super.key,
    required this.tags,
    this.onSelected,
    this.initialIndex = 0,
    this.includeIcon = true,
  });

  @override
  State<TagFilterRow> createState() => _TagFilterRowState();
}

class _TagFilterRowState extends State<TagFilterRow> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  void _onTagTap(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onSelected?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 12.w,
      children: [
        Row(
          spacing: 12.w,
          children: List.generate(widget.tags.length, (index) {
            bool isSecondary = widget.tags[index] == "Mine" || widget.tags[index] == "Completed";
            return Opacity(
              opacity: isSecondary ? 0.6 : 1.0,
              child: CustomTagWidget(
                text: widget.tags[index],
                backgroundColor:
                    selectedIndex == index ? AppColor.c2C3E50 : AppColor.cFFFFFF,
                textColor:
                    selectedIndex == index ? AppColor.cFFFFFF : AppColor.c2C3E50,
                borderColor:
                    selectedIndex == index
                        ? AppColor.cE2E5F0
                        : Colors.transparent,
                onTap: () => _onTagTap(index),
              ),
            );
          }),
        ),

        // CustomTagWidget(
        //   horizontal: 9.h,
        //   vertivcal: 9.h,
        //   borderRadius: 100.r,
        //   isImg: true,
        //   backgroundColor: AppColor.cFFFFFF,
        //   textColor:
        //       selectedIndex == widget.tags.length
        //           ? AppColor.cFFFFFF
        //           : AppColor.c2C3E50,
        //   borderColor:
        //       selectedIndex == widget.tags.length
        //           ? AppColor.cE2E5F0
        //           : Colors.transparent,
        //   onTap: () {},
        // ),
      ],
    );
  }
}
