import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/calender/data/rx_get_trip/api.dart';
import 'package:claradonaldson_app/features/calender/model/calender_response.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_get_documents/api.dart';
import 'package:claradonaldson_app/features/wallet_list/model/documents_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class CalenderListRx extends RxResponseInt<CalenderResponse> {
  CalenderListRx({required super.empty, required super.dataFetcher});

  ValueStream get getTripDetailsStream => dataFetcher.stream;
  final api = CalenderListApi.instance;

  Future<bool> calender({required String date}) async {
    try {
      final data = await api.calender(date: date);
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
        ToastUtil.showSuccessMessage(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
