import 'dart:io';

import 'package:claradonaldson_app/common/custom_network_image.dart';
import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class ProfileImagePicker extends StatelessWidget {
  final ValueNotifier<XFile?> imageNotifier;
  final VoidCallback onTap;
  final String placeholderUrl;
  final double size;

  const ProfileImagePicker({
    super.key,
    required this.imageNotifier,
    required this.onTap,
    required this.placeholderUrl,
    this.size = 96.0,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ValueListenableBuilder(
        valueListenable: imageNotifier,
        builder: (context, value, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100.r),
                child:
                    value == null
                        ? CustomNetworkImage(
                          width: size.h,
                          height: size.h,
                          borderRadius: 100.r,
                          urls: placeholderUrl,
                        )
                        : Image.file(
                          File(value.path),
                          width: 96.h,
                          height: 96.h,
                          fit: BoxFit.cover,
                        ),
              ),
              Positioned(
                bottom: 0.h,
                right: 0.w,
                child: GestureDetector(
                  onTap: onTap,
                  child: Container(
                    // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
                    padding: EdgeInsets.all(8.sp),
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x1E000000),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      Assets.icons.editIcon4,
                      width: 16.w,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
