import 'dart:developer';

import 'package:claradonaldson_app/features/privecy_policy/data/rx_privacy_policy/api.dart';
import 'package:claradonaldson_app/features/privecy_policy/model/privacy_policy_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';

import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class PrivecyPolicyRx extends RxResponseInt<PrivecyPolicyResponse> {
  PrivecyPolicyRx({required super.empty, required super.dataFetcher});

  ValueStream get getTermsStream => dataFetcher.stream;
  final api = PrivecyPolicyApi.instance;

  Future<bool> privecyPolicy() async {
    try {
      final data = await api.privecyPolicy();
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
        //appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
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
