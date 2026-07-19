import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomModalShellWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final bool? istitile;
  const CustomModalShellWidget({
    super.key,
    required this.title,
    required this.child,
    this.istitile,
  });

  @override
  Widget build(BuildContext context) {
    // default true, শুধু explicitly false দিলে hide হবে
    final bool showTitle = istitile != false;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
        backgroundColor: AppColor.cF9FAFB,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.h,
            bottom: 29.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showTitle) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: TextFontStyle.headline20w600c2C3E50fPro),
                    GestureDetector(
                      onTap: () {
                        NavigationService.goBack;
                      },
                      child: const Icon(Icons.close),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceMediumLarge,
              ],
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
