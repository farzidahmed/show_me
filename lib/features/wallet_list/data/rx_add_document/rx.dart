import 'dart:developer';
import 'dart:io';

import 'package:claradonaldson_app/constants/app_constants.dart';
import 'package:claradonaldson_app/features/wallet_list/data/rx_add_document/api.dart';
import 'package:claradonaldson_app/helpers/all_routes.dart';
import 'package:claradonaldson_app/helpers/di.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:claradonaldson_app/helpers/toast.dart';
import 'package:claradonaldson_app/networks/stream_cleaner.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../networks/rx_base.dart';

final class AddDocumentsRx extends RxResponseInt<Map> {
  AddDocumentsRx({required super.empty, required super.dataFetcher});

  ValueStream get getCartStream => dataFetcher.stream;
  final api = AddDocumentsApi.instance;

  Future<bool> addDocumemts({
    required String title,
    required String number,
    required String issueDate,
    required String expiryDate,
    required String notes,
    required String location,
    int? folderId,
    File? file,
  }) async {
    try {
      final data = await api.addDocuments(
        title: title,
        number: number,
        issueDate: issueDate,
        expiryDate: expiryDate,
        notes: notes,
        location: location,
        folderId: folderId,
        file: file,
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
        NavigationService.navigateToReplacementUntil(Routes.loginScreen);
      } else {
        ToastUtil.showLongToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
