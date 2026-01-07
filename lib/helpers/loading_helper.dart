import 'package:claradonaldson_app/constants/color.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'navigation_service.dart';

extension Loader on Future {
  Future<dynamic> waitingForSucess() async {
    showDialog(
      barrierColor: AppColor.c000000.withValues(alpha: 0.1),
      context: NavigationService.context,
      builder:
          (context) => Center(
            child: CircularProgressIndicator(),
            // child: SizedBox(
            //   width: 100,
            //   height: 100,
            //   child: Lottie.asset(
            //     Assets.lottie.loadingAnimation,
            //     fit: BoxFit.contain,
            //   ),
            // ),
          ),
    );

    try {
      // Wait for the original future to complete
      dynamic result = await this;

      return result;
    } finally {
      // Close the loading dialog
      NavigationService.goBack;
    }
  }
}

Future<void> initiInternetChecker() async {
  InternetConnectionChecker.createInstance(
      checkTimeout: const Duration(seconds: 1), checkInterval: const Duration(seconds: 2))
      .onStatusChange
      .listen((status) {
    switch (status) {
      case InternetConnectionStatus.connected:
        ToastUtil.showShortToast('Data connection is available.');
        break;
      case InternetConnectionStatus.disconnected:
       ToastUtil.showShortToast('No internet connection');
        break;
      case InternetConnectionStatus.slow:
        
    }
  });
}
