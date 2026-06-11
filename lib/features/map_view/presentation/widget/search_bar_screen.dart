// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTapIcon;

  const CustomSearchTextField({
    Key? key,
    this.controller,
    this.hintText = 'Search properties',
    this.onTapIcon,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48.h,
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      margin: padding ?? EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0x28000000),
            blurRadius: 3,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          color: Color(0xFF637381),
          fontSize: 16,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w300,
          height: 1.32,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF637381),
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w300,
            height: 1.32,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}
