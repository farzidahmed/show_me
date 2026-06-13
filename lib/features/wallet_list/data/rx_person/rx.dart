import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_person/api.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_response_wallet.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class GetPersonRx extends RxResponseInt<PersonResponseWallet> {
  GetPersonRx({required super.empty, required super.dataFetcher});

  ValueStream get getTripDetailsStream => dataFetcher.stream;
  final api = GetPersonApi.instance;

  Future<bool> getPerson() async {
    try {
      final data = await api.getPerson();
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
        String errorMessage = "Something went wrong";
        if (error.response?.data != null && error.response!.data is Map) {
          errorMessage = error.response!.data["message"] ?? errorMessage;
        } else if (error.response?.statusMessage != null) {
          errorMessage = error.response!.statusMessage!;
        }
        ToastUtil.showErrorMessage(errorMessage);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
