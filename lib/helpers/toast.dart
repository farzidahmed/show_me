import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:fluttertoast/fluttertoast.dart';

final class ToastUtil {
  ToastUtil._();

  static void showErrorMessage(String message) {
    Get.snackbar(
      titleText: Text(
        "Warning",
        style: TextFontStyle.headline16w500C9A9A9AsfPro,
      ),
      messageText: Text(
        message,
        style: TextFontStyle.headline14w400c3D4040sfPro,
      ),
      "",
      message,
      backgroundColor: Colors.red,
      borderRadius: 26.r,
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 8.h, bottom: 16.h),
      snackPosition: SnackPosition.TOP,
    );
  }

  static void showSuccessMessage(String message) {
    Get.snackbar(
      titleText: Text(
        "Successful",
        style: TextFontStyle.headline16w500C9A9A9AsfPro,
      ),
      messageText: Text(
        message,
        style: TextFontStyle.headline14w400c3D4040sfPro,
      ),
      "",
      message,
      backgroundColor: AppColor.cFFFFFF,
      borderRadius: 26.r,
      // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
      margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 8.h, bottom: 8.h),
      snackPosition: SnackPosition.TOP,
    );
  }

  static void showShortToast(String message) {
    Fluttertoast.showToast(msg: message.tr, toastLength: Toast.LENGTH_SHORT);
  }

  static void showLongToast(String message) {
    String trn = message.tr;
    Fluttertoast.showToast(msg: trn, toastLength: Toast.LENGTH_LONG);
  }
}
