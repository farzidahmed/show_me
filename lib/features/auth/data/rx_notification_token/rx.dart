
// ignore_for_file: use_build_context_synchronously

import 'package:claradonaldson_app/features/auth/data/rx_notification_token/api.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:dio/dio.dart';

import 'package:rxdart/rxdart.dart';

import '../../../../../../networks/rx_base.dart';

final class TokenRx extends RxResponseInt<Map> {
  String? errorMessage;

  final api = TokenApi.instance;

  TokenRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> token({required String deviceId, required String fcm}) async {
    try {
      final data = await api.token(deviceId: deviceId, fcm: fcm);
      handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response?.statusCode == 400) {
        ToastUtil.showErrorMessage(
          errorMessage = error.response?.data['message'],
        );
      } else if (error.response?.statusCode == 403) {
        ToastUtil.showErrorMessage(
          errorMessage = error.response?.data['message'],
        );
      } else {
        ToastUtil.showErrorMessage(
          errorMessage = error.response?.data['message'],
        );
      }
    }
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
