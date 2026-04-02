import 'dart:developer';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_get_documents_person/api.dart';
import 'package:claradonaldson_app/features/wallet_list/model/person_docs_response.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../../networks/rx_base.dart';

final class GetdocumentsPersonRx extends RxResponseInt<PersonDocsResponse> {
  GetdocumentsPersonRx({required super.empty, required super.dataFetcher});

  ValueStream get getTripDetailsStream => dataFetcher.stream;
  final api = GetdocumentsPersonApi.instance;

  Future<bool> getDocuments({required int id}) async {
    try {
      final data = await api.getDocuments(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 401) {
        totalDataClean();
        appData.write(kKeyIsLoggedIn, false);
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else if (error.response?.data is Map) {
        ToastUtil.showErrorMessage(
          error.response?.data["message"] ?? "Something went wrong",
        );
      } else if (error.response?.data is String) {
        ToastUtil.showErrorMessage(error.response?.data);
      } else {
        ToastUtil.showErrorMessage("Something went wrong");
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
