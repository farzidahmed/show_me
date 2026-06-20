import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/features/add_to_do_list/presentation/widget/custom_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TagFilterRow extends StatefulWidget {
  final List<String> tags;
  final ValueChanged<int>? onSelected;
  final int initialIndex;
  final bool includeIcon;
  final Widget? trailing;

  const TagFilterRow({
    super.key,
    required this.tags,
    this.onSelected,
    this.initialIndex = 0,
    this.includeIcon = true,
    this.trailing,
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
      children: [
        Row(
          spacing: 12.r,
          children: List.generate(widget.tags.length, (index) {
            final bool isActive = selectedIndex == index;
            return CustomTagWidget(
              text: widget.tags[index],
              // DESIGN DOC FIX — Issue #13:
              // Previously "Mine" and "Completed" tabs were wrapped in
              // Opacity(0.6), making them look faded and unbalanced.
              // The spec says all filter tabs must share one identical style:
              //   Active   → dark navy fill (#2C3E50) + white text
              //   Inactive → white background + ghost outline border (#E2E5F0)
              // The Opacity wrapper has been removed entirely. Colour states now
              // match the spec correctly for all three tabs.
              backgroundColor: isActive ? AppColor.c2C3E50 : AppColor.cFFFFFF,
              textColor: isActive ? AppColor.cFFFFFF : AppColor.c2C3E50,
              // Active border matches the fill colour; inactive uses ghost outline
              borderColor: isActive ? AppColor.c2C3E50 : AppColor.cE2E5F0,
              onTap: () => _onTagTap(index),
            );
          }),
        ),
        if (widget.trailing != null) widget.trailing!,
      ],
    );
  }
}
