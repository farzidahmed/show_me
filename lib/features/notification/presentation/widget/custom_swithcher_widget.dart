import 'package:claradonaldson_app/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const CustomSwitch({super.key, required this.value, required this.onChanged});

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);

    if (widget.value) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(CustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onChanged(!widget.value),
      child: SizedBox(
        width: 40.w,
        // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
        height: 24.h,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                color: widget.value ? AppColor.c2C3E50 : AppColor.cC9C9C9,
                // border: Border.all(color: Colors.grey.shade400, width: 2.w),
              ),
              child: Align(
                alignment: Alignment(_animation.value * 2 - 1, 0),
                child: Container(
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  width: 24.w,
                  // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                  height: 24.h,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.cFFFFFF,
                  ),
                  child: Container(
                    //  margin:  EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.w),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
