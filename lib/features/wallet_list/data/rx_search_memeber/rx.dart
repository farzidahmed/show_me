import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_search_memeber/api.dart';
import 'package:claradonaldson_app/features/wallet_list/model/member_search_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class GetSearchMemeberRx extends RxResponseInt<MemberSearchResponse> {
  GetSearchMemeberRx({required super.empty, required super.dataFetcher});

  ValueStream get getTripDetailsStream => dataFetcher.stream;
  final api = GetSearchMemeberApi.instance;

  Future<bool> getMemberSearch({required String searchQuery}) async {
    try {
      final data = await api.getMemberSearch(searchQuery: searchQuery);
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
