import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/help_center/data/rx_get_message/api.dart';
import 'package:claradonaldson_app/features/help_center/model/get_message_response.dart';
import 'package:claradonaldson_app/features/profile/data/rx_profile/api.dart';
import 'package:claradonaldson_app/features/profile/model/profile_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';

import 'package:rxdart/streams.dart';

import '../../../../../../networks/rx_base.dart';

final class GetMessageRx extends RxResponseInt<GetMessageResponse> {
  GetMessageRx({required super.empty, required super.dataFetcher});

  ValueStream get getMessageStream => dataFetcher.stream;
  final api = GetMessageApi.instance;

  Future<bool> getMessage() async {
    try {
      final data = await api.getMessage();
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
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else {
        ToastUtil.showLongToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
