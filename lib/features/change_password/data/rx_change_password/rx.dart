import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/change_password/data/rx_change_password/api.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class ChangePassRx extends RxResponseInt<Map> {
  ChangePassRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = ChangePassApi.instance;

  Future<bool> changePass({
    required String oldPass,
    required String newPass,
    required String confirmPass,
  }) async {
    try {
      final data = await api.changePass(
        oldPass: oldPass,
        newPass: newPass,
        confirmPass: confirmPass,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        ToastUtil.showLongToast(error.response!.data["message"]);
        // NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else if (error.response!.statusCode == 400) {
        ToastUtil.showLongToast(error.response!.data['message']);
      } else {
        ToastUtil.showErrorMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
