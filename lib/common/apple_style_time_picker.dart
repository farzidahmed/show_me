import 'package:claradonaldson_app/common/custom_button.dart';
import 'package:claradonaldson_app/gen/colors.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';

class AppleStyleTimePicker extends StatefulWidget {
  final TimeOfDay initialTime;
  final Function(TimeOfDay) onTimePicked;

  const AppleStyleTimePicker({
    super.key,
    required this.initialTime,
    required this.onTimePicked,
  });

  @override
  State<AppleStyleTimePicker> createState() => _AppleStyleTimePickerState();
}

class _AppleStyleTimePickerState extends State<AppleStyleTimePicker> {
  late int _selectedHour;
  late int _selectedMinute;
  late int _selectedPeriod; // 0 = AM, 1 = PM

  @override
  void initState() {
    super.initState();
    _selectedHour =
        widget.initialTime.hourOfPeriod == 0
            ? 12
            : widget.initialTime.hourOfPeriod;
    _selectedMinute = widget.initialTime.minute;
    _selectedPeriod = widget.initialTime.period == DayPeriod.am ? 0 : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Time',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
              Text(
                _formatTime(),
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpaceMedium,

          // Time Picker
          SizedBox(
            height: 200.h,
            child: Row(
              children: [
                // Hour Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedHour - 1,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedHour = index + 1;
                      });
                    },
                    children: List.generate(
                      12,
                      (index) => Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      ),
                    ),
                  ),
                ),

                // Minute Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedMinute,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedMinute = index;
                      });
                      // ✅ শুধু state update
                    },
                    children: List.generate(
                      60,
                      (index) => Center(
                        child: Text(
                          index.toString().padLeft(2, '0'),
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      ),
                    ),
                  ),
                ),

                // AM/PM Picker
                Expanded(
                  child: CupertinoPicker(
                    backgroundColor: Colors.transparent,
                    scrollController: FixedExtentScrollController(
                      initialItem: _selectedPeriod,
                    ),
                    itemExtent: 40.h,
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _selectedPeriod = index;
                      });
                    },
                    children: [
                      Center(
                        child: Text('AM', style: TextStyle(fontSize: 20.sp)),
                      ),
                      Center(
                        child: Text('PM', style: TextStyle(fontSize: 20.sp)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          UIHelper.verticalSpaceMedium,

          // SizedBox(
          //   width: double.infinity,
          //   child: ElevatedButton(
          //     onPressed: () {
          //       int hour24 = _selectedHour == 12 ? 0 : _selectedHour;
          //       if (_selectedPeriod == 1) {
          //         hour24 += 12;
          //       }
          //       widget.onTimePicked(
          //         TimeOfDay(hour: hour24, minute: _selectedMinute),
          //       );
          //     },
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: AppColors.,
          //       // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
          //       padding: EdgeInsets.symmetric(vertical: 16.h),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(8.r),
          //       ),
          //     ),
          //     child: Text(
          //       'Done',
          //       style: TextStyle(
          //         fontSize: 16.sp,
          //         fontWeight: FontWeight.w600,
          //         color: Colors.white,
          //       ),
          //     ),
          //   ),
          // ),
          CustomButton(
            onTap: () {
              int hour24 = _selectedHour == 12 ? 0 : _selectedHour;
              if (_selectedPeriod == 1) {
                hour24 += 12;
              }
              widget.onTimePicked(
                TimeOfDay(hour: hour24, minute: _selectedMinute),
              );
            },
            btnName: "Done",
            borderRadius: 40.r,
          ),
        ],
      ),
    );
  }

  String _formatTime() {
    return '$_selectedHour:${_selectedMinute.toString().padLeft(2, '0')} ${_selectedPeriod == 0 ? 'AM' : 'PM'}';
  }
}
